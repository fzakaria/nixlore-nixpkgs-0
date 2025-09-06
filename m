From: "TimQuelch" <TimQuelch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kubernetes: kube-apiserver restarted every 30 minutes
Date: Sat, 06 Sep 2025 11:56:51 +0000
Message-ID: <434442.c3261950236@nixpkgs.nixlore.dev>
In-Reply-To: <434442@nixpkgs.nixlore.dev>
References: <434442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434442#issuecomment-3261950236
X-GitHub-Login: TimQuelch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this issue. Digging deeper into the root cause

- certmgr checks to see if new certs need to be retrieved. One of those checks is that the SANs of the existing cert match the expected 'hosts' values in configuration. The default configuration configures the hosts to include the CN  https://github.com/NixOs/nixpkgs/blob/83ace34b5ccb83e65a7c1436817254602483ec44/nixos/modules/services/cluster/kubernetes/pki.nix#L254
- for some certs the default sets the CN to a value that inclues a colon, e.g "system:kube-apiserver". https://github.com/NixOs/nixpkgs/blob/83ace34b5ccb83e65a7c1436817254602483ec44/nixos/modules/services/cluster/kubernetes/apiserver.nix#L506
- when initially requesting the cert from cfssl, cfssl sets SANs based on the hosts field in the request. It tries to parse as an IP, email, URI, then defaults to DNS. 

I believe the certs with CNs containing colons are being parsed as URIs which mean they do not receive the DNS SAN. This means the SANs on the cert don't match the expected config. This means certmgr will request a new cert every time (each time receiving a mis-configured cert).

One fix is to not set a hosts config that includes a colon.

My quick and dirty fix was to overwrite the certmgr.spec option replacing ':' with '-'. This seems to have worked

```
  services.certmgr.specs = lib.mkForce (
    let
      mkSpec = _: cert: {
        inherit (cert) action;
        authority = {
          remote = "https://${config.services.kubernetes.masterAddress}:${toString config.services.cfssl.port}";
          root_ca = cert.caCert;
          profile = "default";
          auth_key_file = "${config.services.kubernetes.secretsPath}/apitoken.secret";
        };
        certificate = {
          path = cert.cert;
        };
        private_key = cert.privateKeyOptions;
        request = {
          # NOTE: This is the only change
          hosts = [ (lib.replaceString ":" "-" cert.CN) ] ++ cert.hosts;
          inherit (cert) CN;
          key = {
            algo = "rsa";
            size = 2048;
          };
          names = [ cert.fields ];
        };
      };
    in
    lib.mapAttrs mkSpec config.services.kubernetes.pki.certs
  );
```

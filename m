From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ca: set {NIX_,}SSL_CERT_FILE
Date: Wed, 11 Nov 2026 12:15:45 +0000
Message-ID: <578494.rc4537740208@nixpkgs.nixlore.dev>
In-Reply-To: <578494.rc4530126674@nixpkgs.nixlore.dev>
References: <578494@nixpkgs.nixlore.dev> <578494.rc4530126674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578494#discussion_r4537740208
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
> @@ -113,6 +110,15 @@ in
> [...]
>        # P11-Kit trust source.
>        environment.etc."ssl/trust-source".source = "${cacertPackage.p11kit}/etc/ssl/trust-source";
> +
> +      environment.variables = {
> +        NIX_SSL_CERT_FILE = "/etc/ssl/certs/ca-bundle.crt";
> +      };
> +
> +      systemd.units."service.d/10-SSL_CERT_FILE.conf".text = /* ini */ ''

With:

```nix
systemd.units."service.d/10-SSL_CERT_FILE.conf".text = lib.mkForce "";
systemd.services.test = {
  wantedBy = [ "default.target" ];
  script = ''
    echo "$NIX_SSL_CERT_FILE"
  ''
};
```

the output is:

```
[root@test-vm:~]# journalctl -efu test
Nov 11 12:14:00 test-vm systemd[1]: Started test.service.
Nov 11 12:14:01 test-vm systemd[1]: test.service: Deactivated successfully.
```
but with
```nix
systemd.services.test = {
  wantedBy = [ "default.target" ];
  script = ''
    echo "$NIX_SSL_CERT_FILE"
  ''
};
```
the output is
```
[root@test-vm:~]# journalctl -efu test
Nov 11 12:11:48 test-vm systemd[1]: Started test.service.
Nov 11 12:11:48 test-vm test-start[551]: /etc/ssl/certs/ca-bundle.crt
Nov 11 12:11:48 test-vm systemd[1]: test.service: Deactivated successfully.
```

From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nscd: DNS leaks through namespaces
Date: Tue, 03 Mar 2026 23:16:15 +0000
Message-ID: <428554.c3994160290@nixpkgs.nixlore.dev>
In-Reply-To: <428554@nixpkgs.nixlore.dev>
References: <428554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428554#issuecomment-3994160290
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a workaround for this for systemd services, which I wanted to share since it took me quite a while:
```nix
environment.etc = {
  "netns/wg/resolv.conf".text = ''
    hostname <ipv4>
  ''

  "netns/wg/nsswitch.conf".text = ''
    passwd:    files mymachines systemd
    group:     files mymachines systemd
    shadow:    files
    sudoers:   files

    hosts:     files mymachines myhostname dns
    networks:  files

    ethers:    files
    services:  files
    protocols: files
    rpc:       files
  '';
};
```
Then configure your service like so:
```nix
systemd.services.testService = {
  serviceConfig = {
    NetworkNamespacePath = "/var/run/netns/wg";
    PrivateTmp = true;
    PrivateNetwork = true;
    
    # Hide nscd
    TemporaryFileSystem = [
      "/var/run/nscd"
    ];
    
    # Systemd doesn't set these up for you, which is in my opinion a bug.
    # See: https://github.com/systemd/systemd/issues/28694
    BindReadOnlyPaths = [
      "/etc/netns/wg/resolv.conf:/etc/resolv.conf:norbind"
      "/etc/netns/wg/nsswitch.conf:/etc/nsswitch.conf:norbind"
    ];
  };
};
```

From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pihole-web: Unable to start service with only port 80
Date: Tue, 04 Nov 2025 13:46:57 +0000
Message-ID: <458475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458475
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When I want to run pihole only via port 80 (SSL support should be removed with next bigger release) and use a reverse proxy instead, I use this config for pihole-web:
```nix
services.pihole-web = {
  enable = true;
  ports = [
    "80o"
  ];
};
```
The service `pihole-ftl-setup` fails to start. Regardless what options I use. I tried `80`, `"80"`and `"80o"`. I also set the firewall like this:
```nix
networking.firewall = {
      allowedTCPPorts = [
        53
        80
      ];
      allowedUDPPorts = [
        53
      ];
    };
```
When I look at the `pihole-ftl-setup` service, I see only this:
```
Nov 04 07:28:01 host pihole-ftl-setup-start[64408]: [869B blob data]
Nov 04 07:28:01 host pihole-ftl-setup-start[64421]: Communication error. Is FTL running?
Nov 04 07:28:01 host pihole-ftl-setup-start[64407]: Retrying API shortly...
Nov 04 07:28:02 host pihole-ftl-setup-start[64426]: Communication error. Is FTL running?
Nov 04 07:28:02 host pihole-ftl-setup-start[64407]: Retrying API shortly...
Nov 04 07:28:02 host pihole-ftl-setup-start[64436]: Communication error. Is FTL running?
Nov 04 07:28:02 host pihole-ftl-setup-start[64407]: Retrying API shortly...
Nov 04 07:28:03 host pihole-ftl-setup-start[64407]: Communication error. Is FTL running?
Nov 04 07:28:03 host systemd[1]: pihole-ftl-setup.service: Main process exited, code=exited, status=1/FAILURE
```
When I add `services.pihole-ftl.settings.webserver.port = lib.mkForce 80;`, I can see that port 80 is opened (it can finally build) but also port 443 and the frontend isn't reachable. When I open port 443 too, I can rech the GUI over this port.
```
netstat -tulpen
Active Internet connections (only servers)
Proto Recv-Q Send-Q Local Address           Foreign Address         State       User       Inode      PID/Program name    
tcp        0      0 0.0.0.0:53              0.0.0.0:*               LISTEN      996        1845378    11211/pihole-FTL    
tcp        0      0 0.0.0.0:80              0.0.0.0:*               LISTEN      996        1845477    11211/pihole-FTL    
tcp        0      0 0.0.0.0:443             0.0.0.0:*               LISTEN      996        1845478    11211/pihole-FTL    
tcp        0      0 127.0.0.1:5335          0.0.0.0:*               LISTEN      995        30610      283/unbound         
tcp6       0      0 :::22                   :::*                    LISTEN      0          30132      1/systemd           
tcp6       0      0 :::53                   :::*                    LISTEN      996        1845380    11211/pihole-FTL    
tcp6       0      0 :::80                   :::*                    LISTEN      996        1845479    11211/pihole-FTL    
tcp6       0      0 :::443                  :::*                    LISTEN      996        1845480    11211/pihole-FTL    
udp        0      0 0.0.0.0:56356           0.0.0.0:*                           996        1897987    11211/pihole-FTL    
udp        0      0 0.0.0.0:57252           0.0.0.0:*                           996        1897984    11211/pihole-FTL    
udp        0      0 0.0.0.0:53              0.0.0.0:*                           996        1845377    11211/pihole-FTL    
udp        0      0 0.0.0.0:37535           0.0.0.0:*                           996        1897986    11211/pihole-FTL    
udp        0      0 127.0.0.1:5335          0.0.0.0:*                           995        30605      283/unbound         
udp        0      0 0.0.0.0:48437           0.0.0.0:*                           996        1897985    11211/pihole-FTL    
udp6       0      0 :::53                   :::*                                996        1845379    11211/pihole-FTL 
```

### Steps to reproduce

Try to use only an unencrypted port without redirection to an SSL port

### Expected behaviour

Service should start and use only the specified port

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.11-4-pve, NixOS, 25.11 (Xantusia), 25.11.20251028.08dacfc`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `not found`

### Notify maintainers

@averyvigolo 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458475

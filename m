From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/onlyoffice: nginx setup with ipv6 disabled
Date: Mon, 19 Jan 2026 03:22:02 +0000
Message-ID: <481515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481515
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Hello,

I have ipv6 disabled on my system (sysctl net.ipv6.conf.all.disable_ipv6 = 1). The module sets up the following nginx config (my onlyoffice uses port 8092),
```
        upstream onlyoffice-docservice {
                server localhost:8092 ;
        }
```
Unfortunately the use of 'localhost' causes nginx to reach out via ipv6 to onlyoffice. It then timesout and then  connects to ipv4. The module should use `127.0.0.1` instead of `localhost`.



### Steps to reproduce

Setup onlyoffice using,
```
 services.nginx.virtualHosts.${config.services.onlyoffice.hostname} = {
        forceSSL = true;
        listen = [
            { addr = "127.0.0.1"; port = 4430; ssl = true; }
            { addr = "127.0.0.1"; port = 80;   ssl = false; }
        ];
 };

```

### Expected behaviour

Module should recognize that system is ipv4 and use 127.0.0.1 instead of localhost

### Screenshots

_No response_

### Relevant log output

```console
Here a log from nginx showing timeout
Jan 19 07:27:39 nas nginx[1092983]: 2026/01/19 07:27:39 [error] 1092983#1092983: *3879 upstream timed out (110: Connection timed out) while connecting to upstream, client: 127.0.0.1, server: onlyoffice.blah.com, request: "GET /9.2.1-izlbadgzx640y9yyn8b5wqdh5cscfkd4/fonts/007 HTTP/2.0", upstream: "http://[::1]:8092/fonts/007", host: "onlyoffice.blah.com", referrer: "https://onlyoffice.blah.com/9.2.1-izlbadgzx640y9yyn8b5wqdh5cscfkd4/web-apps/apps/documenteditor/main/index.html?_dc=0&lang=en&customer=ONLYOFFICE&type=desktop&frameEditorId=iframeEditor&isForm=false&compact=true&parentOrigin=https://cloud.blah.com&uitheme=theme-system&fileType=docx"
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.13, NixOS, 26.05 (Yarara), 26.05.20260116.e4bae1b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/store/kfcxqcxb9hcq6x33sg4cmwakbb1ifwg9-source`


### Notify maintainers


@raboof 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/481515

From: "schoettl" <schoettl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/lasuite-docs: minimal enableNginx configuration has CORS problems
Date: Thu, 14 Aug 2025 06:18:46 +0000
Message-ID: <433567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433567
X-GitHub-Login: schoettl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Hi maintainers,

I tried to get Docs working with `enableNginx = true` and a pretty minimal setup. In my understanding, it should then work without extra nginx config?
```nix
   services.lasuite-docs = {
    enable = true;
    domain = "docs.xxx.de";
    s3Url = "http://${config.services.minio.listenAddress}";
    redis.createLocally = true;
    postgresql.createLocally = true;
    enableNginx = true;
  };
  services.minio = {
    enable = true;
    listenAddress = "127.0.0.1:9000";
  };
  networking.extraHosts = "127.0.0.1   docs.xxx.de";
```
The landing page http://docs.xxx.de/ shows animated loading circles but – looking into the browser console – the page has CORS errors because it tries to access https://docs.xxx.de/api/v1.0/me via HTTPS.

### Steps to reproduce

Go to http://docs.xxx.de/, open browser console and check Console or Network tab.

### Expected behaviour

nginx should serve the Docs app

### Screenshots

https://github.com/user-attachments/assets/b2117560-2978-44ca-9887-f01fce8854af

### Relevant log output
```console
Cross-origin request blocked: The same-origin policy prevents reading the external resource at https://docs.xxx.de/api/v1.0/users/me/. (Reason: CORS request failed). Status code: (null).
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.05 (Warbler), 25.05.20250811.ddae11e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos, nixos-unstable"`
 - channels(jakob): `""`
 - nixpkgs: `/nix/store/jc20fn62lhbsjmhji3pjji3dq7n73m3k-source`

### Notify maintainers

@soyouzpanda

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/433567

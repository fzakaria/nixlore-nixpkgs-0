From: "Vagahbond" <Vagahbond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.ente: Creating public sharing links
Date: Sat, 25 Jul 2026 00:49:54 +0000
Message-ID: <545451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545451
X-GitHub-Login: Vagahbond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Using the Ente Nixos Module, everything works perfectly except for one thing: publicly sharing albums and pictures. 

Public album sharing links lead to login forms instead of the shared content.

### Steps to reproduce

0) Setup Ente on your NixOS server using the latest NixOS Ente module (no overlay or override, mainly default settings)
1) Log into your account on any client
2) Create an album an put any picture in it
3) Click "share album"
4) Click "create public link"
5) Copy link and paste in a browser that is not logged in any Ente account

### Expected behaviour

When sharing generated public links, I get a link back that points to "albums.mydomain.com/blablabla" which is expected. 

When I click on the URL, I am expecting to see the shared album without logging in.

What actually happens is that I am presented a login form.


### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I am pretty sure the problem is there : https://github.com/NixOS/nixpkgs/blob/e2587caef70cea85dd97d7daab492899902dbf5d/nixos/modules/services/web-apps/ente.nix#L347 

Instead of running the albums app separately, the nixos module is re-directing album sharing links to the main app via nginx. 

I have not found enough documentation or resources to prove this intuition right, or wrong.



### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.39, NixOS, 26.11 (Zokor), 26.11.20260723.7525d99`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/5ljrgyqskjl8g5kxm88a8gl8251m801x-source`

### Notify maintainers

@oddlama 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545451

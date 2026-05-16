From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixosTests.jool.nat64
Date: Sat, 16 May 2026 12:53:06 +0000
Message-ID: <520902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520902
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce
```
nix-build -A nixosTests.jool.nat64
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/328794449/nixlog/1

### Relevant log output
```console
client: must succeed: curl --fail -s http://[64:ff9b::203.0.113.16] | grep -q IPv4!
server # [   11.464736] webserver-start[1141]: Listening on 0.0.0.0 80
server # [   11.522713] webserver-start[1141]: Connection received on 203.0.113.1 53455
server # [   11.526662] webserver-start[1141]: GET / HTTP/1.1
client: (finished: must succeed: curl --fail -s http://[64:ff9b::203.0.113.16] | grep -q IPv4!, in 0.07 seconds)
(finished: subtest: Client can connect to the WAN webserver, in 0.12 seconds)
subtest: Router BIB entries are correctly populated
router: must succeed: jool bib display | grep -q 'Dynamic TCP.*2001:db8::8'
server # [   11.529153] webserver-start[1141]: Host: [64:ff9b::cb00:7110]
server # [   11.532746] webserver-start[1141]: User-Agent: curl/8.19.0
server # [   11.535315] webserver-start[1141]: Accept: */*
server # [   11.537908] webserver-start[1141]:
server # [   11.547283] webserver-start[1143]: Listening on 0.0.0.0 80
router: output: 
!!! Test "Router BIB entries are correctly populated" failed with error: "command `jool bib display | grep -q 'Dynamic TCP.*2001:db8::8'` failed (exit code 1)"
!!! Traceback (most recent call last):
!!!   File "<string>", line 15, in <module>
!!!     router.succeed("jool bib display | grep -q 'Dynamic TCP.*2001:db8::8'")
!!! 
!!! RequestedAssertionFailed: command `jool bib display | grep -q 'Dynamic TCP.*2001:db8::8'` failed (exit code 1)
cleanup
```
### Additional context

The bib on the router has the following entries (IPv4 instead of IPv6):
```
$ jool bib display
[Static TCP] 203.0.113.1#80 - homeserver#http
[Dynamic TCP] 203.0.113.1#56313 - client#35566
```
### System metadata

nixosTest

### Notify maintainers

@fpletz @rnhmjoj

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/520902

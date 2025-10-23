From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: etcd.deps.etcdserver
Date: Thu, 23 Oct 2025 06:30:38 +0000
Message-ID: <454788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454788
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```
nix build github:NixOS/nixpkgs/3d2db9755e7815937fb7b8f089fad9b44bc416d8#legacyPackages.x86_64-linux.etcd.deps.etcdserver
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/309835251

### Relevant log output

```console
{"level":"warn","msg":"malformed basic auth encoding"}
{"level":"warn","msg":"incorrect password","user-name":"root"}
{"level":"warn","msg":"a user does not have root role for resource","root-user":"user","root-role-name":"root","resource-path":"path"}
{"level":"warn","msg":"invalid access for user on key","user-name":"user","key":"/foo"}
{"level":"warn","msg":"a user does not have root role for resource","root-user":"user","root-role-name":"root","resource-path":"path"}
{"level":"warn","msg":"incorrect password","user-name":"user"}
{"level":"warn","msg":"incorrect password","user-name":"user"}
{"level":"warn","msg":"incorrect password","user-name":"user"}
{"level":"warn","msg":"invalid access for a guest role on key","role-name":"guest","key":"/bar"}
{"level":"warn","msg":"invalid access for a guest role on key","role-name":"guest","key":"/bar"}
{"level":"warn","msg":"a user does not have root role for resource","root-user":"user","root-role-name":"root","resource-path":"path"}
{"level":"warn","msg":"invalid access for user on key","user-name":"user","key":"/foo"}
{"level":"warn","msg":"malformed basic auth encoding"}
{"level":"warn","msg":"malformed basic auth encoding"}
{"level":"warn","msg":"malformed basic auth encoding"}
--- FAIL: TestUserFromClientCertificate (0.00s)
panic: x509: SAN dNSName is malformed [recovered, repanicked]

goroutine 226 [running]:
testing.tRunner.func1.2({0xce51c0, 0xc000050700})
        /nix/store/k1kn1c59ss7nq6agdppzq3krwmi3xqy4-go-1.25.2/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
        /nix/store/k1kn1c59ss7nq6agdppzq3krwmi3xqy4-go-1.25.2/share/go/src/testing/testing.go:1875 +0x35b
panic({0xce51c0?, 0xc000050700?})
        /nix/store/k1kn1c59ss7nq6agdppzq3krwmi3xqy4-go-1.25.2/share/go/src/runtime/panic.go:783 +0x132
go.etcd.io/etcd/server/v3/etcdserver/api/v2http.tlsAuthedRequest(0xc000432dc0, {0xe244cf?, 0xe244bf?})
        /build/source-patched/server/etcdserver/api/v2http/client_auth_test.go:467 +0x176
go.etcd.io/etcd/server/v3/etcdserver/api/v2http.TestUserFromClientCertificate(0xc000602540)
        /build/source-patched/server/etcdserver/api/v2http/client_auth_test.go:824 +0x5ce
testing.tRunner(0xc000602540, 0xe6e410)
        /nix/store/k1kn1c59ss7nq6agdppzq3krwmi3xqy4-go-1.25.2/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
        /nix/store/k1kn1c59ss7nq6agdppzq3krwmi3xqy4-go-1.25.2/share/go/src/testing/testing.go:1997 +0x465
FAIL    go.etcd.io/etcd/server/v3/etcdserver/api/v2http 0.015s
FAIL
```

### Additional context

https://github.com/NixOS/nixpkgs/commit/b997b9093d8f is the first failing.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.48, NixOS, 25.11 (Xantusia), j_8bab7fc_20251019091933`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/8w058qfi2dc43d1alxmcfjx3p2bmb58g-source`



### Notify maintainers

@dtomvan 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [ ] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/454788

From: "josvazg" <josvazg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go: Go 1.25 fails to link on MacOS for certain libraries
Date: Fri, 10 Oct 2025 10:39:00 +0000
Message-ID: <450645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450645
X-GitHub-Login: josvazg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

On a Mac, trying to use Go 1.25 with certain libraries, the code fails to link. E.g.:
```shell
% go test ./...
# sample.io/nixgo125.test
/nix/store/mkdfnr1nkfj2kznxyag9pypbxp3wqqdv-go-1.25.1/share/go/pkg/tool/darwin_arm64/link: running clang failed: exit status 1
/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/clang -arch arm64 -Wl,-S -Wl,-x -o $WORK/b001/nixgo125.test -Qunused-arguments /var/folders/q1/03gyc3y147n93jgd8gxzr9k00000gp/T/go-link-1127382618/go.o /var/folders/q1/03gyc3y147n93jgd8gxzr9k00000gp/T/go-link-1127382618/000000.o /var/folders/q1/03gyc3y147n93jgd8gxzr9k00000gp/T/go-link-1127382618/000001.o /var/folders/q1/03gyc3y147n93jgd8gxzr9k00000gp/T/go-link-1127382618/000002.o /var/folders/q1/03gyc3y147n93jgd8gxzr9k00000gp/T/go-link-1127382618/000003.o /var/folders/q1/03gyc3y147n93jgd8gxzr9k00000gp/T/go-link-1127382618/000004.o /var/folders/q1/03gyc3y147n93jgd8gxzr9k00000gp/T/go-link-1127382618/000005.o /var/folders/q1/03gyc3y147n93jgd8gxzr9k00000gp/T/go-link-1127382618/000006.o /var/folders/q1/03gyc3y147n93jgd8gxzr9k00000gp/T/go-link-1127382618/000007.o /var/folders/q1/03gyc3y147n93jgd8gxzr9k00000gp/T/go-link-1127382618/000008.o /var/folders/q1/03gyc3y147n93jgd8gxzr9k00000gp/T/go-link-1127382618/000009.o /var/folders/q1/03gyc3y147n93jgd8gxzr9k00000gp/T/go-link-1127382618/000010.o /var/folders/q1/03gyc3y147n93jgd8gxzr9k00000gp/T/go-link-1127382618/000011.o /var/folders/q1/03gyc3y147n93jgd8gxzr9k00000gp/T/go-link-1127382618/000012.o -lresolv -framework CoreFoundation -framework Security -O2 -g -O2 -g -framework CoreFoundation
Undefined symbols for architecture arm64:
  "_SecTrustCopyCertificateChain", referenced from:
      _crypto/x509/internal/macos.x509_SecTrustCopyCertificateChain_trampoline.abi0 in go.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
```
### Steps to reproduce

Create this file **shell.nix** file:
```nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = [
    pkgs.go
  ];
}
```
Do:
```shell
$ go mod init sample.io/nixgo125
```
Add this sample **main_test.go** file:
```go
package main_test

import (
	"context"
	"fmt"
	"testing"
	"time"

	"sigs.k8s.io/controller-runtime/pkg/envtest"
)

func TestControllerRuntimeEnv(t *testing.T) {
	t.Log("Setting up envtest for controller-runtime...")
	_, cancel := context.WithTimeout(context.Background(), 1*time.Minute)
	defer cancel()
	testEnv := &envtest.Environment{}
	_, err := testEnv.Start()
	if err != nil {
		t.Fatalf("Failed to start envtest environment: %v", err)
	}
	fmt.Println("envtest environment started successfully.")
	if err := testEnv.Stop(); err != nil {
		t.Fatalf("Failed to stop envtest environment: %v", err)
	}
	t.Log("envtest environment stopped successfully.")
}
```
run `go mod tidy`
then
```shell
go test .
```
Will output:
```
# sample.io/nixgo125.test
/Users/jose.vazquez/go/pkg/mod/golang.org/toolchain@v0.0.1-go1.25.1.darwin-arm64/pkg/tool/darwin_arm64/link: running clang failed: exit status 1
/nix/store/k4mvgh65zn6xb4f6zs9kypz4lq8sgmk3-clang-wrapper-19.1.7/bin/clang -arch arm64 -Wl,-S -Wl,-x -o $WORK/b001/nixgo125.test -Qunused-arguments /private/tmp/nix-shell-33310-0/go-link-2758258749/go.o /private/tmp/nix-shell-33310-0/go-link-2758258749/000000.o /private/tmp/nix-shell-33310-0/go-link-2758258749/000001.o /private/tmp/nix-shell-33310-0/go-link-2758258749/000002.o /private/tmp/nix-shell-33310-0/go-link-2758258749/000003.o /private/tmp/nix-shell-33310-0/go-link-2758258749/000004.o /private/tmp/nix-shell-33310-0/go-link-2758258749/000005.o /private/tmp/nix-shell-33310-0/go-link-2758258749/000006.o /private/tmp/nix-shell-33310-0/go-link-2758258749/000007.o /private/tmp/nix-shell-33310-0/go-link-2758258749/000008.o /private/tmp/nix-shell-33310-0/go-link-2758258749/000009.o /private/tmp/nix-shell-33310-0/go-link-2758258749/000010.o /private/tmp/nix-shell-33310-0/go-link-2758258749/000011.o /private/tmp/nix-shell-33310-0/go-link-2758258749/000012.o -lresolv -O2 -g -framework CoreFoundation -framework Security -O2 -g -framework CoreFoundation
Undefined symbols for architecture arm64:
  "_SecTrustCopyCertificateChain", referenced from:
      _crypto/x509/internal/macos.x509_SecTrustCopyCertificateChain_trampoline.abi0 in go.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)

FAIL	sample.io/nixgo125 [build failed]
FAIL
```
This can be fixed by running `CGO_ENABLED=0` but that only works for unit tests, more complex tests requiring actual network access might require access to MacOS libraries.

### Expected behaviour

Test should at least compile and run normally.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.26.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/p0viy6c21l1z2gvv0jqkhf0na7j97skc-nixpkgs/nixpkgs`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@NixOS/golang

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450645

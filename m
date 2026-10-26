From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.05] paisa: add patch for CVE-2026-116067
Date: Mon, 26 Oct 2026 11:39:36 +0000
Message-ID: <579187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579187
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Upstream issue: https://github.com/ananthakumaran/paisa/issues/420

Backport fix for CVE-2026-116067 (#579130) by applying upstream commit https://github.com/ananthakumaran/paisa/commit/035949351f7c0d0f90ecf767aa1e28b4d5a0ae31 on top of v0.7.4. A version bump to v0.7.8 was avoided because v0.7.5..v0.7.8 include several NodeJS and Golang toolchain and version bumps as well as new features.

Because of the subPackage configuration the upstream regression tests do not run during the build, I ran them manually (output, see below).

Test output
Without fix (v0.7.4 + `editor_test.go` only):
```
 >: git checkout v0.7.4
 >: git checkout 035949351f7c0d0f90ecf767aa1e28b4d5a0ae31 -- internal/server/editor_test.go
 >: mkdir -p web/static && touch web/static/index.html
 >: nix-shell -p go --run 'go test ./internal/server/ -v -run "Traversal|DoesNotExpand"'
=== RUN   TestEditorRejectsTraversal
=== RUN   TestEditorRejectsTraversal/ledger
    editor_test.go:59:
        	Error Trace:	/Users/skowalak/paisa/internal/server/editor_test.go:59
        	Error:      	Not equal:
        	            	expected: string("Invalid file name")
        	            	actual  : <nil>(<nil>)
        	Test:       	TestEditorRejectsTraversal/ledger
=== RUN   TestEditorRejectsTraversal/sheet
    editor_test.go:59:
        	Error Trace:	/Users/skowalak/paisa/internal/server/editor_test.go:59
        	Error:      	Not equal:
        	            	expected: string("Invalid file name")
        	            	actual  : <nil>(<nil>)
        	Test:       	TestEditorRejectsTraversal/sheet
--- FAIL: TestEditorRejectsTraversal (0.00s)
    --- FAIL: TestEditorRejectsTraversal/ledger (0.00s)
    --- FAIL: TestEditorRejectsTraversal/sheet (0.00s)
=== RUN   TestDeleteBackupsDoesNotExpandFilename
=== RUN   TestDeleteBackupsDoesNotExpandFilename/ledger
    editor_test.go:85:
        	Error Trace:	/Users/skowalak/paisa/internal/server/editor_test.go:85
        	Error:      	file "/private/tmp/nix-shell-72699-2943633709/TestDeleteBackupsDoesNotExpandFilenameledger811257345/001/main[1].ledger.backup.1" exists
        	Test:       	TestDeleteBackupsDoesNotExpandFilename/ledger
=== RUN   TestDeleteBackupsDoesNotExpandFilename/sheet
    editor_test.go:85:
        	Error Trace:	/Users/skowalak/paisa/internal/server/editor_test.go:85
        	Error:      	file "/private/tmp/nix-shell-72699-2943633709/TestDeleteBackupsDoesNotExpandFilenamesheet789809097/001/main[1].paisa.backup.1" exists
        	Test:       	TestDeleteBackupsDoesNotExpandFilename/sheet
--- FAIL: TestDeleteBackupsDoesNotExpandFilename (0.00s)
    --- FAIL: TestDeleteBackupsDoesNotExpandFilename/ledger (0.00s)
    --- FAIL: TestDeleteBackupsDoesNotExpandFilename/sheet (0.00s)
FAIL
FAIL	github.com/ananthakumaran/paisa/internal/server	0.221s
FAIL
```
With fix (v0.7.4 + 0359493):
```
 >: git reset --hard v0.7.4
 >: git cherry-pick 035949351f7c0d0f90ecf767aa1e28b4d5a0ae31
 >: nix-shell -p go --run 'go test ./internal/server/ -v -run "Traversal|DoesNotExpand"'
=== RUN   TestEditorRejectsTraversal
=== RUN   TestEditorRejectsTraversal/ledger
=== RUN   TestEditorRejectsTraversal/sheet
--- PASS: TestEditorRejectsTraversal (0.00s)
    --- PASS: TestEditorRejectsTraversal/ledger (0.00s)
    --- PASS: TestEditorRejectsTraversal/sheet (0.00s)
=== RUN   TestDeleteBackupsDoesNotExpandFilename
=== RUN   TestDeleteBackupsDoesNotExpandFilename/ledger
=== RUN   TestDeleteBackupsDoesNotExpandFilename/sheet
--- PASS: TestDeleteBackupsDoesNotExpandFilename (0.00s)
    --- PASS: TestDeleteBackupsDoesNotExpandFilename/ledger (0.00s)
    --- PASS: TestDeleteBackupsDoesNotExpandFilename/sheet (0.00s)
PASS
ok  	github.com/ananthakumaran/paisa/internal/server	0.227s
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579187
base-commit: 05ef9fcb4899dbaebdffc835482ea2eafc2bf785

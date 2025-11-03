From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: docker-language-server
Date: Mon, 03 Nov 2025 18:26:55 +0000
Message-ID: <458182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458182
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix build nixpkgs#docker-language-server`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/311667586

### Relevant log output
```console
Running phase: checkPhase
∅  internal/cache
∅  internal/configuration
∅  internal/hub
∅  internal/pkg/cli
∅  internal/pkg/cli/metadata
∅  internal/pkg/lsp/textdocument
∅  internal/pkg/server
∅  internal/tliron/glsp
∅  internal/tliron/glsp/protocol
∅  internal/tliron/glsp/server
∅  cmd/docker-language-server (1ms)
✓  internal/types (19ms)
✓  releaser (19ms)
✓  internal/telemetry (20ms)
✓  internal/bake/hcl/parser (24ms)
✖  internal/dockerfile (167ms)
✓  internal/pkg/document (185ms)
✓  internal/bake/hcl (565ms)
✖  internal/compose (582ms)

=== Skipped
=== SKIP: internal/compose TestCompletion_WindowsRootFolder (0.00s)
    completion_test.go:5052: skipping on non-Windows systems as it will not have a C:\ folder

=== SKIP: internal/pkg/document TestDocumentPath_Windows (0.00s)

=== Failed
=== FAIL: internal/compose TestCompletion_ImageTags/docker/lsp:g (0.00s)
    completion_test.go:5529: 
                Error Trace:    github.com/docker/docker-language-server/internal/compose/completion_test.go:5529
                Error:          Not equal: 
                                expected: &protocol.CompletionList{IsIncomplete:false, Items:[]protocol.CompletionItem{protocol.CompletionItem{Label:"golang", Kind:(*protocol.CompletionItemKind)(0xc000836f88), Tags:[]protocol.CompletionItemTag(nil), Detail:(*string)(nil), Documentation:interface {}(nil), Deprecated:(*bool)(nil), Preselect:(*bool)(nil), SortText:(*string)(nil), FilterText:(*string)(nil), InsertText:(*string)(nil), InsertTextFormat:(*protocol.InsertTextFormat)(nil), InsertTextMode:(*protocol.InsertTextMode)(nil), TextEdit:interface {}(nil), AdditionalTextEdits:[]protocol.TextEdit(nil), CommitCharacters:[]string(nil), Command:(*protocol.Command)(nil), Data:interface {}(nil)}}}
                                actual  : &protocol.CompletionList{IsIncomplete:false, Items:[]protocol.CompletionItem{}}
                                
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -2,22 +2,3 @@
                                  IsIncomplete: (bool) false,
                                - Items: ([]protocol.CompletionItem) (len=1) {
                                -  (protocol.CompletionItem) {
                                -   Label: (string) (len=6) "golang",
                                -   Kind: (*protocol.CompletionItemKind)(9),
                                -   Tags: ([]protocol.CompletionItemTag) <nil>,
                                -   Detail: (*string)(<nil>),
                                -   Documentation: (interface {}) <nil>,
                                -   Deprecated: (*bool)(<nil>),
                                -   Preselect: (*bool)(<nil>),
                                -   SortText: (*string)(<nil>),
                                -   FilterText: (*string)(<nil>),
                                -   InsertText: (*string)(<nil>),
                                -   InsertTextFormat: (*protocol.InsertTextFormat)(<nil>),
                                -   InsertTextMode: (*protocol.InsertTextMode)(<nil>),
                                -   TextEdit: (interface {}) <nil>,
                                -   AdditionalTextEdits: ([]protocol.TextEdit) <nil>,
                                -   CommitCharacters: ([]string) <nil>,
                                -   Command: (*protocol.Command)(<nil>),
                                -   Data: (interface {}) <nil>
                                -  }
                                + Items: ([]protocol.CompletionItem) {
                                  }
                Test:           TestCompletion_ImageTags/docker/lsp:g

=== FAIL: internal/compose TestCompletion_ImageTags/'docker/lsp:g' (0.01s)
    completion_test.go:5529: 
                Error Trace:    github.com/docker/docker-language-server/internal/compose/completion_test.go:5529
                Error:          Not equal: 
                                expected: &protocol.CompletionList{IsIncomplete:false, Items:[]protocol.CompletionItem{protocol.CompletionItem{Label:"golang", Kind:(*protocol.CompletionItemKind)(0xc000836f8c), Tags:[]protocol.CompletionItemTag(nil), Detail:(*string)(nil), Documentation:interface {}(nil), Deprecated:(*bool)(nil), Preselect:(*bool)(nil), SortText:(*string)(nil), FilterText:(*string)(nil), InsertText:(*string)(nil), InsertTextFormat:(*protocol.InsertTextFormat)(nil), InsertTextMode:(*protocol.InsertTextMode)(nil), TextEdit:interface {}(nil), AdditionalTextEdits:[]protocol.TextEdit(nil), CommitCharacters:[]string(nil), Command:(*protocol.Command)(nil), Data:interface {}(nil)}}}
                                actual  : &protocol.CompletionList{IsIncomplete:false, Items:[]protocol.CompletionItem{}}
                                
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -2,22 +2,3 @@
                                  IsIncomplete: (bool) false,
                                - Items: ([]protocol.CompletionItem) (len=1) {
                                -  (protocol.CompletionItem) {
                                -   Label: (string) (len=6) "golang",
                                -   Kind: (*protocol.CompletionItemKind)(9),
                                -   Tags: ([]protocol.CompletionItemTag) <nil>,
                                -   Detail: (*string)(<nil>),
                                -   Documentation: (interface {}) <nil>,
                                -   Deprecated: (*bool)(<nil>),
                                -   Preselect: (*bool)(<nil>),
                                -   SortText: (*string)(<nil>),
                                -   FilterText: (*string)(<nil>),
                                -   InsertText: (*string)(<nil>),
                                -   InsertTextFormat: (*protocol.InsertTextFormat)(<nil>),
                                -   InsertTextMode: (*protocol.InsertTextMode)(<nil>),
                                -   TextEdit: (interface {}) <nil>,
                                -   AdditionalTextEdits: ([]protocol.TextEdit) <nil>,
                                -   CommitCharacters: ([]string) <nil>,
                                -   Command: (*protocol.Command)(<nil>),
                                -   Data: (interface {}) <nil>
                                -  }
                                + Items: ([]protocol.CompletionItem) {
                                  }
                Test:           TestCompletion_ImageTags/'docker/lsp:g'

=== FAIL: internal/compose TestCompletion_ImageTags/"docker/lsp:g" (0.00s)
    completion_test.go:5529: 
                Error Trace:    github.com/docker/docker-language-server/internal/compose/completion_test.go:5529
                Error:          Not equal: 
                                expected: &protocol.CompletionList{IsIncomplete:false, Items:[]protocol.CompletionItem{protocol.CompletionItem{Label:"golang", Kind:(*protocol.CompletionItemKind)(0xc000836f90), Tags:[]protocol.CompletionItemTag(nil), Detail:(*string)(nil), Documentation:interface {}(nil), Deprecated:(*bool)(nil), Preselect:(*bool)(nil), SortText:(*string)(nil), FilterText:(*string)(nil), InsertText:(*string)(nil), InsertTextFormat:(*protocol.InsertTextFormat)(nil), InsertTextMode:(*protocol.InsertTextMode)(nil), TextEdit:interface {}(nil), AdditionalTextEdits:[]protocol.TextEdit(nil), CommitCharacters:[]string(nil), Command:(*protocol.Command)(nil), Data:interface {}(nil)}}}
                                actual  : &protocol.CompletionList{IsIncomplete:false, Items:[]protocol.CompletionItem{}}
                                
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -2,22 +2,3 @@
                                  IsIncomplete: (bool) false,
                                - Items: ([]protocol.CompletionItem) (len=1) {
                                -  (protocol.CompletionItem) {
                                -   Label: (string) (len=6) "golang",
                                -   Kind: (*protocol.CompletionItemKind)(9),
                                -   Tags: ([]protocol.CompletionItemTag) <nil>,
                                -   Detail: (*string)(<nil>),
                                -   Documentation: (interface {}) <nil>,
                                -   Deprecated: (*bool)(<nil>),
                                -   Preselect: (*bool)(<nil>),
                                -   SortText: (*string)(<nil>),
                                -   FilterText: (*string)(<nil>),
                                -   InsertText: (*string)(<nil>),
                                -   InsertTextFormat: (*protocol.InsertTextFormat)(<nil>),
                                -   InsertTextMode: (*protocol.InsertTextMode)(<nil>),
                                -   TextEdit: (interface {}) <nil>,
                                -   AdditionalTextEdits: ([]protocol.TextEdit) <nil>,
                                -   CommitCharacters: ([]string) <nil>,
                                -   Command: (*protocol.Command)(<nil>),
                                -   Data: (interface {}) <nil>
                                -  }
                                + Items: ([]protocol.CompletionItem) {
                                  }
                Test:           TestCompletion_ImageTags/"docker/lsp:g"

=== FAIL: internal/compose TestCompletion_ImageTags/ubuntu:20. (0.00s)
    completion_test.go:5529: 
                Error Trace:    github.com/docker/docker-language-server/internal/compose/completion_test.go:5529
                Error:          Not equal: 
                                expected: &protocol.CompletionList{IsIncomplete:false, Items:[]protocol.CompletionItem{protocol.CompletionItem{Label:"20.04", Kind:(*protocol.CompletionItemKind)(0xc000836f94), Tags:[]protocol.CompletionItemTag(nil), Detail:(*string)(nil), Documentation:interface {}(nil), Deprecated:(*bool)(nil), Preselect:(*bool)(nil), SortText:(*string)(nil), FilterText:(*string)(nil), InsertText:(*string)(nil), InsertTextFormat:(*protocol.InsertTextFormat)(nil), InsertTextMode:(*protocol.InsertTextMode)(nil), TextEdit:interface {}(nil), AdditionalTextEdits:[]protocol.TextEdit(nil), CommitCharacters:[]string(nil), Command:(*protocol.Command)(nil), Data:interface {}(nil)}, protocol.CompletionItem{Label:"20.10", Kind:(*protocol.CompletionItemKind)(0xc000836f98), Tags:[]protocol.CompletionItemTag(nil), Detail:(*string)(nil), Documentation:interface {}(nil), Deprecated:(*bool)(nil), Preselect:(*bool)(nil), SortText:(*string)(nil), FilterText:(*string)(nil), InsertText:(*string)(nil), InsertTextFormat:(*protocol.InsertTextFormat)(nil), InsertTextMode:(*protocol.InsertTextMode)(nil), TextEdit:interface {}(nil), AdditionalTextEdits:[]protocol.TextEdit(nil), CommitCharacters:[]string(nil), Command:(*protocol.Command)(nil), Data:interface {}(nil)}}}
                                actual  : &protocol.CompletionList{IsIncomplete:false, Items:[]protocol.CompletionItem{}}
                                
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -2,41 +2,3 @@
                                  IsIncomplete: (bool) false,
                                - Items: ([]protocol.CompletionItem) (len=2) {
                                -  (protocol.CompletionItem) {
                                -   Label: (string) (len=5) "20.04",
                                -   Kind: (*protocol.CompletionItemKind)(9),
                                -   Tags: ([]protocol.CompletionItemTag) <nil>,
                                -   Detail: (*string)(<nil>),
                                -   Documentation: (interface {}) <nil>,
                                -   Deprecated: (*bool)(<nil>),
                                -   Preselect: (*bool)(<nil>),
                                -   SortText: (*string)(<nil>),
                                -   FilterText: (*string)(<nil>),
                                -   InsertText: (*string)(<nil>),
                                -   InsertTextFormat: (*protocol.InsertTextFormat)(<nil>),
                                -   InsertTextMode: (*protocol.InsertTextMode)(<nil>),
                                -   TextEdit: (interface {}) <nil>,
                                -   AdditionalTextEdits: ([]protocol.TextEdit) <nil>,
                                -   CommitCharacters: ([]string) <nil>,
                                -   Command: (*protocol.Command)(<nil>),
                                -   Data: (interface {}) <nil>
                                -  },
                                -  (protocol.CompletionItem) {
                                -   Label: (string) (len=5) "20.10",
                                -   Kind: (*protocol.CompletionItemKind)(9),
                                -   Tags: ([]protocol.CompletionItemTag) <nil>,
                                -   Detail: (*string)(<nil>),
                                -   Documentation: (interface {}) <nil>,
                                -   Deprecated: (*bool)(<nil>),
                                -   Preselect: (*bool)(<nil>),
                                -   SortText: (*string)(<nil>),
                                -   FilterText: (*string)(<nil>),
                                -   InsertText: (*string)(<nil>),
                                -   InsertTextFormat: (*protocol.InsertTextFormat)(<nil>),
                                -   InsertTextMode: (*protocol.InsertTextMode)(<nil>),
                                -   TextEdit: (interface {}) <nil>,
                                -   AdditionalTextEdits: ([]protocol.TextEdit) <nil>,
                                -   CommitCharacters: ([]string) <nil>,
                                -   Command: (*protocol.Command)(<nil>),
                                -   Data: (interface {}) <nil>
                                -  }
                                + Items: ([]protocol.CompletionItem) {
                                  }
                Test:           TestCompletion_ImageTags/ubuntu:20.

=== FAIL: internal/compose TestCompletion_ImageTags (0.01s)

=== FAIL: internal/dockerfile TestInlayHint/alpine:3.16 (0.00s)
    inlayHint_test.go:118: 
                Error Trace:    github.com/docker/docker-language-server/internal/dockerfile/inlayHint_test.go:118
                Error:          Not equal: 
                                expected: []protocol.InlayHint{protocol.InlayHint{Position:protocol.Position{Line:0x0, Character:0x10}, Label:"(last pushed 1 year ago)", Kind:(*protocol.InlayHintKind)(nil), TextEdits:[]protocol.TextEdit(nil), Tooltip:(*interface {})(0xc00044e350), PaddingLeft:(*bool)(0xc0004fa26e), PaddingRight:(*bool)(nil), Data:interface {}(nil)}}
                                actual  : []protocol.InlayHint{}
                                
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1,15 +1,2 @@
                                -([]protocol.InlayHint) (len=1) {
                                - (protocol.InlayHint) {
                                -  Position: (protocol.Position) {
                                -   Line: (uint32) 0,
                                -   Character: (uint32) 16
                                -  },
                                -  Label: (string) (len=24) "(last pushed 1 year ago)",
                                -  Kind: (*protocol.InlayHintKind)(<nil>),
                                -  TextEdits: ([]protocol.TextEdit) <nil>,
                                -  Tooltip: (*string)((len=23) "2024-01-27 00:47:58 UTC"),
                                -  PaddingLeft: (*bool)(true),
                                -  PaddingRight: (*bool)(<nil>),
                                -  Data: (interface {}) <nil>
                                - }
                                +([]protocol.InlayHint) {
                                 }
                Test:           TestInlayHint/alpine:3.16

=== FAIL: internal/dockerfile TestInlayHint/prom/prometheus:v2.6.1 (0.00s)
    inlayHint_test.go:118: 
                Error Trace:    github.com/docker/docker-language-server/internal/dockerfile/inlayHint_test.go:118
                Error:          Not equal: 
                                expected: []protocol.InlayHint{protocol.InlayHint{Position:protocol.Position{Line:0x0, Character:0x1b}, Label:"(last pushed 6 years ago)", Kind:(*protocol.InlayHintKind)(nil), TextEdits:[]protocol.TextEdit(nil), Tooltip:(*interface {})(0xc00044e360), PaddingLeft:(*bool)(0xc0004fa26f), PaddingRight:(*bool)(nil), Data:interface {}(nil)}}
                                actual  : []protocol.InlayHint{}
                                
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1,15 +1,2 @@
                                -([]protocol.InlayHint) (len=1) {
                                - (protocol.InlayHint) {
                                -  Position: (protocol.Position) {
                                -   Line: (uint32) 0,
                                -   Character: (uint32) 27
                                -  },
                                -  Label: (string) (len=25) "(last pushed 6 years ago)",
                                -  Kind: (*protocol.InlayHintKind)(<nil>),
                                -  TextEdits: ([]protocol.TextEdit) <nil>,
                                -  Tooltip: (*string)((len=23) "2019-01-15 20:13:35 UTC"),
                                -  PaddingLeft: (*bool)(true),
                                -  PaddingRight: (*bool)(<nil>),
                                -  Data: (interface {}) <nil>
                                - }
                                +([]protocol.InlayHint) {
                                 }
                Test:           TestInlayHint/prom/prometheus:v2.6.1

=== FAIL: internal/dockerfile TestInlayHint (0.04s)

DONE 1741 tests, 2 skipped, 8 failures in 0.583s
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.6, NixOS, 25.11 (Xantusia), 25.11.20251103.b3d51a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.2`
 - nixpkgs: `/nix/store/9zf8254ag9jsh8kwx625iqy0pp5iph6g-source`

### Notify maintainers

@baongoc124

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458182

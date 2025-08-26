From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: anyrun
Date: Tue, 26 Aug 2025 21:25:23 +0000
Message-ID: <437276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437276
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

build anyrun

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/305729834/nixlog/1

### Relevant log output

```console
anyrun> error: unicode codepoint changing visible direction of text present in literal
anyrun>     --> /build/source/target/x86_64-unknown-linux-gnu/release/build/symbols-910aa749944661d4/out/unicode.rs:7336:32
anyrun>      |
anyrun> 7336 | (r#"LEFT-TO-RIGHT EMBEDDING"#, r#"�"#),
anyrun>      |                                ^^^-^^
anyrun>      |                                |  |
anyrun>      |                                |  '\u{202a}'
anyrun>      |                                this literal contains an invisible unicode text flow control codepoint
anyrun>      |
anyrun>      = note: these kind of unicode codepoints change the way text flows on applications that support them, but can cause confusion because they change the order of characters on the screen
anyrun>      = note: `#[deny(text_direction_codepoint_in_literal)]` on by default
anyrun>      = help: if their presence wasn't intentional, you can remove them
anyrun> help: if you want to keep them but make them visible in your source code, you can escape them
anyrun>      |
anyrun> 7336 - (r#"LEFT-TO-RIGHT EMBEDDING"#, r#"�"#),
anyrun> 7336 + (r#"LEFT-TO-RIGHT EMBEDDING"#, r#"\u{202a}"#),
anyrun>      |
anyrun>
anyrun> error: unicode codepoint changing visible direction of text present in literal
anyrun>     --> /build/source/target/x86_64-unknown-linux-gnu/release/build/symbols-910aa749944661d4/out/unicode.rs:7337:32
anyrun>      |
anyrun> 7337 | (r#"RIGHT-TO-LEFT EMBEDDING"#, r#"�"#),
anyrun>      |                                ^^^-^^
anyrun>      |                                |  |
anyrun>      |                                |  '\u{202b}'
anyrun>      |                                this literal contains an invisible unicode text flow control codepoint
anyrun>      |
anyrun>      = note: these kind of unicode codepoints change the way text flows on applications that support them, but can cause confusion because they change the order of characters on the screen
anyrun>      = help: if their presence wasn't intentional, you can remove them
anyrun> help: if you want to keep them but make them visible in your source code, you can escape them
anyrun>      |
anyrun> 7337 - (r#"RIGHT-TO-LEFT EMBEDDING"#, r#"�"#),
anyrun> 7337 + (r#"RIGHT-TO-LEFT EMBEDDING"#, r#"\u{202b}"#),
anyrun>      |
anyrun>
anyrun> error: unicode codepoint changing visible direction of text present in literal
anyrun>     --> /build/source/target/x86_64-unknown-linux-gnu/release/build/symbols-910aa749944661d4/out/unicode.rs:7338:35
anyrun>      |
anyrun> 7338 | (r#"POP DIRECTIONAL FORMATTING"#, r#"�"#),
anyrun>      |                                   ^^^-^^
anyrun>      |                                   |  |
anyrun>      |                                   |  '\u{202c}'
anyrun>      |                                   this literal contains an invisible unicode text flow control codepoint
anyrun>      |
anyrun>      = note: these kind of unicode codepoints change the way text flows on applications that support them, but can cause confusion because they change the order of characters on the screen
anyrun>      = help: if their presence wasn't intentional, you can remove them
anyrun> help: if you want to keep them but make them visible in your source code, you can escape them
anyrun>      |
anyrun> 7338 - (r#"POP DIRECTIONAL FORMATTING"#, r#"�"#),
anyrun> 7338 + (r#"POP DIRECTIONAL FORMATTING"#, r#"\u{202c}"#),
anyrun>      |
anyrun>
anyrun> error: unicode codepoint changing visible direction of text present in literal
anyrun>     --> /build/source/target/x86_64-unknown-linux-gnu/release/build/symbols-910aa749944661d4/out/unicode.rs:7339:31
anyrun>      |
anyrun> 7339 | (r#"LEFT-TO-RIGHT OVERRIDE"#, r#"�"#),
anyrun>      |                               ^^^-^^
anyrun>      |                               |  |
anyrun>      |                               |  '\u{202d}'
anyrun>      |                               this literal contains an invisible unicode text flow control codepoint
anyrun>      |
anyrun>      = note: these kind of unicode codepoints change the way text flows on applications that support them, but can cause confusion because they change the order of characters on the screen
anyrun>      = help: if their presence wasn't intentional, you can remove them
anyrun> help: if you want to keep them but make them visible in your source code, you can escape them
anyrun>      |
anyrun> 7339 - (r#"LEFT-TO-RIGHT OVERRIDE"#, r#"�"#),
anyrun> 7339 + (r#"LEFT-TO-RIGHT OVERRIDE"#, r#"\u{202d}"#),
anyrun>      |
anyrun>
anyrun> error: unicode codepoint changing visible direction of text present in literal
anyrun>     --> /build/source/target/x86_64-unknown-linux-gnu/release/build/symbols-910aa749944661d4/out/unicode.rs:7340:31
anyrun>      |
anyrun> 7340 | (r#"RIGHT-TO-LEFT OVERRIDE"#, r#"�"#),
anyrun>      |                               ^^^-^^
anyrun>      |                               |  |
anyrun>      |                               |  '\u{202e}'
anyrun>      |                               this literal contains an invisible unicode text flow control codepoint
anyrun>      |
anyrun>      = note: these kind of unicode codepoints change the way text flows on applications that support them, but can cause confusion because they change the order of characters on the screen
anyrun>      = help: if their presence wasn't intentional, you can remove them
anyrun> help: if you want to keep them but make them visible in your source code, you can escape them
anyrun>      |
anyrun> 7340 - (r#"RIGHT-TO-LEFT OVERRIDE"#, r#"�"#),
anyrun> 7340 + (r#"RIGHT-TO-LEFT OVERRIDE"#, r#"\u{202e}"#),
anyrun>      |
anyrun>
anyrun> error: unicode codepoint changing visible direction of text present in literal
anyrun>     --> /build/source/target/x86_64-unknown-linux-gnu/release/build/symbols-910aa749944661d4/out/unicode.rs:7395:30
anyrun>      |
anyrun> 7395 | (r#"LEFT-TO-RIGHT ISOLATE"#, r#"�"#),
anyrun>      |                              ^^^-^^
anyrun>      |                              |  |
anyrun>      |                              |  '\u{2066}'
anyrun>      |                              this literal contains an invisible unicode text flow control codepoint
anyrun>      |
anyrun>      = note: these kind of unicode codepoints change the way text flows on applications that support them, but can cause confusion because they change the order of characters on the screen
anyrun>      = help: if their presence wasn't intentional, you can remove them
anyrun> help: if you want to keep them but make them visible in your source code, you can escape them
anyrun>      |
anyrun> 7395 - (r#"LEFT-TO-RIGHT ISOLATE"#, r#"�"#),
anyrun> 7395 + (r#"LEFT-TO-RIGHT ISOLATE"#, r#"\u{2066}"#),
anyrun>      |
anyrun>
anyrun> error: unicode codepoint changing visible direction of text present in literal
anyrun>     --> /build/source/target/x86_64-unknown-linux-gnu/release/build/symbols-910aa749944661d4/out/unicode.rs:7396:30
anyrun>      |
anyrun> 7396 | (r#"RIGHT-TO-LEFT ISOLATE"#, r#"�"#),
anyrun>      |                              ^^^-^^
anyrun>      |                              |  |
anyrun>      |                              |  '\u{2067}'
anyrun>      |                              this literal contains an invisible unicode text flow control codepoint
anyrun>      |
anyrun>      = note: these kind of unicode codepoints change the way text flows on applications that support them, but can cause confusion because they change the order of characters on the screen
anyrun>      = help: if their presence wasn't intentional, you can remove them
anyrun> help: if you want to keep them but make them visible in your source code, you can escape them
anyrun>      |
anyrun> 7396 - (r#"RIGHT-TO-LEFT ISOLATE"#, r#"�"#),
anyrun> 7396 + (r#"RIGHT-TO-LEFT ISOLATE"#, r#"\u{2067}"#),
anyrun>      |
anyrun>
anyrun> error: unicode codepoint changing visible direction of text present in literal
anyrun>     --> /build/source/target/x86_64-unknown-linux-gnu/release/build/symbols-910aa749944661d4/out/unicode.rs:7397:29
anyrun>      |
anyrun> 7397 | (r#"FIRST STRONG ISOLATE"#, r#"�"#),
anyrun>      |                             ^^^-^^
anyrun>      |                             |  |
anyrun>      |                             |  '\u{2068}'
anyrun>      |                             this literal contains an invisible unicode text flow control codepoint
anyrun>      |
anyrun>      = note: these kind of unicode codepoints change the way text flows on applications that support them, but can cause confusion because they change the order of characters on the screen
anyrun>      = help: if their presence wasn't intentional, you can remove them
anyrun> help: if you want to keep them but make them visible in your source code, you can escape them
anyrun>      |
anyrun> 7397 - (r#"FIRST STRONG ISOLATE"#, r#"�"#),
anyrun> 7397 + (r#"FIRST STRONG ISOLATE"#, r#"\u{2068}"#),
anyrun>      |
anyrun>
anyrun> error: unicode codepoint changing visible direction of text present in literal
anyrun>     --> /build/source/target/x86_64-unknown-linux-gnu/release/build/symbols-910aa749944661d4/out/unicode.rs:7398:32
anyrun>      |
anyrun> 7398 | (r#"POP DIRECTIONAL ISOLATE"#, r#"�"#),
anyrun>      |                                ^^^-^^
anyrun>      |                                |  |
anyrun>      |                                |  '\u{2069}'
anyrun>      |                                this literal contains an invisible unicode text flow control codepoint
anyrun>      |
anyrun>      = note: these kind of unicode codepoints change the way text flows on applications that support them, but can cause confusion because they change the order of characters on the screen
anyrun>      = help: if their presence wasn't intentional, you can remove them
anyrun> help: if you want to keep them but make them visible in your source code, you can escape them
anyrun>      |
anyrun> 7398 - (r#"POP DIRECTIONAL ISOLATE"#, r#"�"#),
anyrun> 7398 + (r#"POP DIRECTIONAL ISOLATE"#, r#"\u{2069}"#),
anyrun>      |
anyrun>
anyrun> warning: allow(text_direction_codepoint_in_literal) is ignored unless specified at crate level
anyrun>  --> /build/source/target/x86_64-unknown-linux-gnu/release/build/symbols-910aa749944661d4/out/unicode.rs:1:9
anyrun>   |
anyrun> 1 | #[allow(text_direction_codepoint_in_literal)]
anyrun>   |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
anyrun>   |
anyrun>   = note: `#[warn(unused_attributes)]` on by default
anyrun>
anyrun> warning: `symbols` (lib) generated 1 warning
anyrun> error: could not compile `symbols` (lib) due to 9 previous errors; 1 warning emitted
anyrun> warning: build failed, waiting for other jobs to finish...
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.16.1, NixOS, 25.11 (Xantusia), 25.11.20250819.2007595`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.30.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`

### Notify maintainers

@NotAShelf 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437276

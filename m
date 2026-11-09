From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fresh-editor: add missing oniguruma to fix build
Date: Mon, 09 Nov 2026 13:23:55 +0000
Message-ID: <585026.c6741147524@nixpkgs.nixlore.dev>
In-Reply-To: <585026@nixpkgs.nixlore.dev>
References: <585026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585026#issuecomment-6741147524
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get errors like this when building:
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585026`
Commit: `4f283c65efddd0ebae30755e6c4999aacd68d63e`

---
### `x86_64-linux`
<details>
  <summary>❌ 1 package failed to build:</summary>
  <ul>
    <li>fresh-editor</li>
  </ul>
</details>


---
<details>
<summary>fresh-editor</summary>
<pre>failures:

---- services::release_checker::tests::test_update_checker_detects_new_version stdout ----

thread &#x27;services::release_checker::tests::test_update_checker_detects_new_version&#x27; (18026) panicked at crates/fresh-editor/src/services/release_checker.rs:381:9:
assertion failed: checker.is_update_available()

---- services::release_checker::tests::test_update_checker_no_update_when_current stdout ----

thread &#x27;services::release_checker::tests::test_update_checker_no_update_when_current&#x27; (18027) panicked at crates/fresh-editor/src/services/release_checker.rs:407:9:
assertion failed: checker.get_cached_result().is_some()


failures:
    services::release_checker::tests::test_update_checker_detects_new_version
    services::release_checker::tests::test_update_checker_no_update_when_current

test result: FAILED. 2684 passed; 2 failed; 2 ignored; 0 measured; 2 filtered out; finished in 12.02s

error: test failed, to rerun pass `-p fresh-editor --lib`</pre>
</details>
```
Is this because a new version of fresh has already been released? (Haven't had time to look into the tests yet).

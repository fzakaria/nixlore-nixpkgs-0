From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomat: enable support for darwin
Date: Mon, 12 Oct 2026 22:02:15 +0000
Message-ID: <573348.c6133428517@nixpkgs.nixlore.dev>
In-Reply-To: <573348@nixpkgs.nixlore.dev>
References: <573348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573348#issuecomment-6133428517
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this on `aarch64-darwin` and it fails in `checkPhase`: one of tomat's own tests shells out to `plutil`, which isn't available in the build sandbox.

```
test service::tests::launchd_service_is_a_valid_plist ... FAILED

thread 'service::tests::launchd_service_is_a_valid_plist' panicked at src/service.rs:733:14:
called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }

test result: FAILED. 91 passed; 1 failed; 0 ignored; 0 measured; 2 filtered out
```

Skipping that test on Darwin fixes it. With the following added to `checkFlags`, the package builds and `tomat --version` prints `2.13.0`:

```diff
@@ checkFlags = [
     "--skip=timer::tests::test_icon_path_creation"
     "--skip=timer::tests::test_notification_icon_config"
     "--skip=integration::"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Needs plutil, which is not available in the sandbox
+    "--skip=service::tests::launchd_service_is_a_valid_plist"
   ];
```

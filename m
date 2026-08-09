From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: 2.12.0 -> 2.13.0
Date: Sun, 09 Aug 2026 11:11:41 +0000
Message-ID: <550209.r4891203931@nixpkgs.nixlore.dev>
In-Reply-To: <550209@nixpkgs.nixlore.dev>
References: <550209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550209#pullrequestreview-4891203931
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be the same problem as with `tailscale` package's disabled `TestUDP` and `tsshd`'s disabled `TestQUIC` tests. The `__darwinAllowLocalNetworking` doesn't catch this as local networking for some reason. It should be safe to disable these tests as it should only affect the build sandbox and not runtime behaviour.

Unfortunately after disabling the tests that we saw earlier, there are many new failing tests, either we can disable them one by one:

```diff
diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
index 51679505e08f..4ee2dee097d4 100644
--- a/pkgs/by-name/po/pocket-id/package.nix
+++ b/pkgs/by-name/po/pocket-id/package.nix
@@ -45,9 +38,53 @@ buildGo127Module (finalAttrs: {
     cp -r ${finalAttrs.frontend}/lib/pocket-id-frontend/dist frontend/dist
   '';

-  checkFlags = [
-    "-tags=unit"
-  ];
+  checkFlags =
+    let
+      darwinSkippedTests = [
+        # many tests time out when waiting for 127.0.0.1 even with `__darwinAllowLocalNetworking = true`
+        # caused by `quic.DialAddr` of `quic-go`
+        "TestService_NewService"
+        "TestService_GetConfig"
+        "TestService_UpdateAppConfig"
+        "TestService_UpdateAppConfigValues"
+        "TestService_ListAppConfig"
+        "TestService_CIMDURLAllowlist"
+        "TestSendBindsAddressAndReplacesOutstandingToken"
+        "TestSendBindsAddressAndReplacesOutstandingToken"
+        "TestVerifyConsumesTokenAndMarksBoundAddressVerified"
+        "TestVerifyRejectsTokenAfterAddressChanges"
+        "TestVerifyDoesNotConsumeStateForWrongToken"
+        "TestVerifyRejectsExpiredToken"
+        "TestVerifyRestoresActorStateAfterDatabaseWriteFailure"
+        "TestVerifyPreservesNewActorStateAfterDatabaseWriteFailure"
+        "TestSendDiscardsTokenWhenEmailDeliveryFails"
+        "TestRateLimitMiddleware"
+        "TestExchangeTokenSuccess"
+        "TestExchangeTokenAcceptsAmbiguousAliases"
+        "TestExchangeTokenInvalidToken"
+        "TestExchangeTokenDeviceMismatch"
+        "TestExchangeTokenRejectsDisabledUser"
+        "TestSignupTokenActorConsume"
+        "TestSignupTokenActorConsumeNotFound"
+        "TestSignupTokenActorCreateExpired"
+        "TestSignupTokenActorRelease"
+        "TestSignupTokenActorDelete"
+        "TestSignupTokenActorMigrateDoesNotOverwrite"
+        "TestMigrateSignupTokens"
+        "TestSignUpConsumesTokenOnSuccess"
+        "TestSignUpCompensatesTokenOnFailure"
+        "TestSignUpRejectsInvalidToken"
+        "TestSignUpInitialAdminCreatesAdmin"
+        "TestSignUpInitialAdminAllowsRetryAfterFailure"
+        "TestSignUpInitialAdminRejectsExistingInstallation"
+      ];
+    in
+    [
+      "-tags=unit"
+    ]
+    ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+      "-skip=^${builtins.concatStringsSep "$|^" darwinSkippedTests}$"
+    ];

   # required for TestIsURLPrivate
   __darwinAllowLocalNetworking = finalAttrs.finalPackage.doCheck;
```

or what seems to be more maintainable is just disable tests on darwin altogether:

```diff
diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
index fce6aed69892..695a0c954926 100644
--- a/pkgs/by-name/po/pocket-id/package.nix
+++ b/pkgs/by-name/po/pocket-id/package.nix
@@ -42,7 +42,9 @@ buildGo127Module (finalAttrs: {
   ];
 
   # required for TestIsURLPrivate
-  __darwinAllowLocalNetworking = finalAttrs.finalPackage.doCheck;
+  # many tests time out on darwin when waiting for 127.0.0.1 even with `__darwinAllowLocalNetworking = true`
+  # caused by `quic.DialAddr` of `quic-go`
+  doCheck = !stdenvNoCC.hostPlatform.isDarwin;
 
   preFixup = ''
     mv $out/bin/cmd $out/bin/pocket-id
```

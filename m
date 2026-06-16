From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] nss_latest: 3.124 -> 3.125; firefox: 151.0.4 -> 152.0; 140.11.0esr -> 140.12.0esr
Date: Tue, 16 Jun 2026 00:11:26 +0000
Message-ID: <532035.c4713594147@nixpkgs.nixlore.dev>
In-Reply-To: <532035@nixpkgs.nixlore.dev>
References: <532035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532035#issuecomment-4713594147
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
In file included from /nix/var/nix/builds/nix-63926-587816949/firefox-152.0/objdir/dom/webauthn/Unified_mm_dom_webauthn0.mm:2:
/nix/var/nix/builds/nix-63926-587816949/firefox-152.0/dom/webauthn/MacOSWebAuthnService.mm:424:35: error: property 'prf' not found on object of type 'ASAuthorizationSecurityKeyPublicKeyCredentialRegistration *'
  424 |         if (securityKeyCredential.prf) {
      |                                   ^
/nix/var/nix/builds/nix-63926-587816949/firefox-152.0/dom/webauthn/MacOSWebAuthnService.mm:425:54: error: property 'prf' not found on object of type 'ASAuthorizationSecurityKeyPublicKeyCredentialRegistration *'
  425 |           prfSupported.emplace(securityKeyCredential.prf.isSupported);
      |                                                      ^
/nix/var/nix/builds/nix-63926-587816949/firefox-152.0/dom/webauthn/MacOSWebAuthnService.mm:426:37: error: property 'prf' not found on object of type 'ASAuthorizationSecurityKeyPublicKeyCredentialRegistration *'
  426 |           if (securityKeyCredential.prf.first) {
      |                                     ^
/nix/var/nix/builds/nix-63926-587816949/firefox-152.0/dom/webauthn/MacOSWebAuthnService.mm:427:66: error: property 'prf' not found on object of type 'ASAuthorizationSecurityKeyPublicKeyCredentialRegistration *'
  427 |             prfFirst.emplace(NSDataToArray(securityKeyCredential.prf.first));
      |                                                                  ^
/nix/var/nix/builds/nix-63926-587816949/firefox-152.0/dom/webauthn/MacOSWebAuthnService.mm:429:37: error: property 'prf' not found on object of type 'ASAuthorizationSecurityKeyPublicKeyCredentialRegistration *'
  429 |           if (securityKeyCredential.prf.second) {
      |                                     ^
/nix/var/nix/builds/nix-63926-587816949/firefox-152.0/dom/webauthn/MacOSWebAuthnService.mm:430:67: error: property 'prf' not found on object of type 'ASAuthorizationSecurityKeyPublicKeyCredentialRegistration *'
  430 |             prfSecond.emplace(NSDataToArray(securityKeyCredential.prf.second));
      |                                                                   ^
/nix/var/nix/builds/nix-63926-587816949/firefox-152.0/dom/webauthn/MacOSWebAuthnService.mm:507:35: error: property 'prf' not found on object of type 'ASAuthorizationSecurityKeyPublicKeyCredentialAssertion *'
  507 |         if (securityKeyCredential.prf) {
      |                                   ^
/nix/var/nix/builds/nix-63926-587816949/firefox-152.0/dom/webauthn/MacOSWebAuthnService.mm:508:37: error: property 'prf' not found on object of type 'ASAuthorizationSecurityKeyPublicKeyCredentialAssertion *'
  508 |           if (securityKeyCredential.prf.first) {
      |                                     ^
/nix/var/nix/builds/nix-63926-587816949/firefox-152.0/dom/webauthn/MacOSWebAuthnService.mm:509:66: error: property 'prf' not found on object of type 'ASAuthorizationSecurityKeyPublicKeyCredentialAssertion *'
  509 |             prfFirst.emplace(NSDataToArray(securityKeyCredential.prf.first));
      |                                                                  ^
/nix/var/nix/builds/nix-63926-587816949/firefox-152.0/dom/webauthn/MacOSWebAuthnService.mm:511:37: error: property 'prf' not found on object of type 'ASAuthorizationSecurityKeyPublicKeyCredentialAssertion *'
  511 |           if (securityKeyCredential.prf.second) {
      |                                     ^
/nix/var/nix/builds/nix-63926-587816949/firefox-152.0/dom/webauthn/MacOSWebAuthnService.mm:512:67: error: property 'prf' not found on object of type 'ASAuthorizationSecurityKeyPublicKeyCredentialAssertion *'
  512 |             prfSecond.emplace(NSDataToArray(securityKeyCredential.prf.second));
      |                                                                   ^
/nix/var/nix/builds/nix-63926-587816949/firefox-152.0/dom/webauthn/MacOSWebAuthnService.mm:924:48: error: property 'prf' not found on object of type 'ASAuthorizationSecurityKeyPublicKeyCredentialRegistrationRequest *'
  924 |               crossPlatformRegistrationRequest.prf = prfRegistrationInput;
      |                                                ^
/nix/var/nix/builds/nix-63926-587816949/firefox-152.0/dom/webauthn/MacOSWebAuthnService.mm:1354:45: error: property 'prf' not found on object of type 'ASAuthorizationSecurityKeyPublicKeyCredentialAssertionRequest *'
 1354 |               crossPlatformAssertionRequest.prf = prfAssertionInput;
```

I think this means the apple-sdk is too old. @booxter

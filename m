From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] losslesscut: 3.69.0 -> 3.70.1; fix update script; use dynamic patching
Date: Sun, 25 Oct 2026 22:14:22 +0000
Message-ID: <578801.rc4372693316@nixpkgs.nixlore.dev>
In-Reply-To: <578801.rc4372478393@nixpkgs.nixlore.dev>
References: <578801@nixpkgs.nixlore.dev> <578801.rc4372478393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578801#discussion_r4372693316
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
> @@ -19,35 +19,16 @@ let
> [...]
> -    '';
> +    hash = "sha256-GT1oXlgg0uUdf171NRSXM5uZjetj7bRr3LgZQ8eLXK4=";
>    };
> 
>    patches = [
> -    # fixes a few things that try to guess whether it's a dev build
> -    ./undev.patch
> -    ./disable-update-check.patch

> this removes a change to the settings dialog that makes it clear that "check for updates" doesn't work. I'd like to keep that.

Do you mean this one
```diff
diff --git i/src/main/configStore.ts w/src/main/configStore.ts
index 3a80d2aa..b95546a9 100644
--- i/src/main/configStore.ts
+++ w/src/main/configStore.ts
@@ -154,7 +154,6 @@ const defaults: Config = {
   captureFrameQuality: 0.95,
   captureFrameFileNameFormat: 'timestamp',
   enableNativeHevc: true,
-  enableUpdateCheck: true,
   cleanupChoices: {
     trashTmpFiles: true, askForCleanup: true, closeFile: true, cleanupAfterExport: false,
   },
```
or this one?
```diff
@@ -204,7 +204,7 @@ function Settings({
           <Row>
             <KeyCell>{t('Check for updates on startup?')}</KeyCell>
             <td>
-              <Switch checked={enableUpdateCheck} onCheckedChange={setEnableUpdateCheck} />
+              (always disabled in nixpkgs build)
             </td>
           </Row>
         )}
```
I'll re-implement both in `postPatch`.

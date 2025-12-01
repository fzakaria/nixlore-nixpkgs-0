From: "schromp" <schromp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadlock-mod-manager: 0.10.1 -> 0.11.1
Date: Mon, 01 Dec 2025 15:54:13 +0000
Message-ID: <466159.r3525754587@nixpkgs.nixlore.dev>
In-Reply-To: <466159@nixpkgs.nixlore.dev>
References: <466159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466159#pullrequestreview-3525754587
X-GitHub-Login: schromp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

When i build the patch is broken. The following should be the updated one:
```
diff --git a/apps/desktop/src/app.tsx b/apps/desktop/src/app.tsx
index 4e8a7e9..6858bc4 100644
--- a/apps/desktop/src/app.tsx
+++ b/apps/desktop/src/app.tsx
@@ -66,14 +66,6 @@ const App = () => {
                       <Outlet />
                     </Layout>
                     <GlobalPluginRenderer />
-                    <UpdateDialog
-                      downloadProgress={downloadProgress}
-                      isDownloading={isDownloading}
-                      onOpenChange={handleDismiss}
-                      onUpdate={handleUpdate}
-                      open={showUpdateDialog}
-                      update={update}
-                    />
                     <OnboardingWizard />
                   </TauriAppWindowProvider>
                 </AlertDialogProvider>
```
Ill look into making an upstream change so this patch isnt necesarry anymore

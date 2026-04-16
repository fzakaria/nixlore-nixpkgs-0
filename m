From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ENTE: Build fails
Date: Thu, 16 Apr 2026 05:09:04 +0000
Message-ID: <510450.c4257518914@nixpkgs.nixlore.dev>
In-Reply-To: <510450@nixpkgs.nixlore.dev>
References: <510450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510450#issuecomment-4257518914
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those substitutions shouldn't be removed because that functionality is being relied on most likely. We need to figure out how those changed.

For `apps/payments/src/services/billing.ts` you can see in the [git blame](https://github.com/ente-io/ente/blame/main/web/apps/payments/src/services/billing.ts#L497) that `https://ente.io` was changed to `https://ente.com`, so that substitution will need to replace `https://ente.com` with `enteMainUrl`.

For `apps/photos/src/pages/shared-albums.tsx`, this moved around a bit to `web/apps/albums/src/public-album/page/PublicAlbumPage.tsx` and was also changed to `.com`:
1. Renamed to [web/apps/albums/src/pages/index.tsx‎](https://github.com/ente-io/ente/commit/47eb59dc3be1b25dcfb8154206e9eceb372158f8#diff-26db573b2e38277867f848806d4d49d49848ce618f46050aea6dddd35b16d837)
2. Moved to `web/apps/albums/src/public-album/page/PublicAlbumPage.tsx`, and you can see the matching line [here](https://github.com/ente-io/ente/commit/1701af040035628c56beb601805b4f5b0eb2c168#diff-e6efe2aa0b15e66455f2d52ed966a51a7294dbe737c1e49d125d6ba0caff975bR275-R276)

For ` apps/accounts/src/pages/index.tsx`, this has stayed the same so doesn't need a change. (see [here](https://github.com/ente-io/ente/blob/7dc9de4e80ecdef3c8ee41fd20caa32b1a717eea/web/apps/accounts/src/pages/index.tsx#L6))

It seems like these changes should be made to unblock the build, but I wonder if it's worth a separate effort to see if there are any other usages since there quite a few `ente.com` links floating around in `web/apps/`.

Usages
```
$ grep -R ente.com .
./payments/src/services/billing.ts:                "None of the required query parameters were supplied, redirecting to the ente.com",
./payments/src/services/billing.ts:    window.location.href = "https://ente.com";
./embed/src/components/EmbedFileListWithViewer.tsx:                            href="https://ente.com"
./embed/src/pages/index.tsx:                    // Only redirect to ente.com if this is NOT a custom/self-hosted instance
./embed/src/pages/index.tsx:                        window.location.href = "https://ente.com";
./auth/src/pages/auth.tsx:            <a href="https://ente.com/auth/#download-auth" download>
./auth/src/pages/share.tsx:                href="https://ente.com/auth"
./cast/src/pages/index.tsx:                <a href="https://ente.com/cast" target="_blank" rel="noopener">
./cast/src/pages/index.tsx:                    ente.com/cast
./ensu/src/components/chat/ChatDialogs.tsx:                                            "https://ente.com/blog/ensu/",
./ensu/src/components/chat/ChatDialogs.tsx:                                            "https://ente.com/privacy",
./ensu/src/components/chat/ChatDialogs.tsx:                                            "https://ente.com/terms",
./twoof3/src/features/twoof3/utils/export.ts:const APP_LINK = "2of3.ente.com";
./twoof3/src/features/twoof3/utils/export.ts:      <div class="byline">by <a href="https://ente.com" target="_blank" rel="noopener">Ente</a></div>
./twoof3/src/pages/index.tsx:const APP_LINK = "2of3.ente.com";
./twoof3/src/pages/index.tsx:        question: "What if 2of3.ente.com is unavailable?",
./twoof3/src/pages/index.tsx:                                    href="https://ente.com"
./twoof3/src/pages/index.tsx:                                    href="https://ente.com"
./locker/src/components/LockerHead.tsx:    "https://ente.com/static/locker-meta-preview-0db171b861bdbc3262b8289e40cf7efe.png";
./locker/src/components/LockerSupportDrawer.tsx:    const handleHelp = () => openURL("https://ente.com/help/photos/");
./locker/src/components/LockerSupportDrawer.tsx:    const handleBlog = () => openURL("https://ente.com/blog/");
./locker/src/components/LockerSupportDrawer.tsx:    const handleSupport = () => initiateEmail("support@ente.com");
./locker/src/components/LockerSupportDrawer.tsx:                        <Tooltip title="support@ente.com">
./locker/src/components/LockerSocialFooter.tsx:        url: "https://ente.com/discord",
./locker/src/components/LockerAboutDrawer.tsx:                    onClick={() => openExternal("https://ente.com/privacy")}
./locker/src/components/LockerAboutDrawer.tsx:                    onClick={() => openExternal("https://ente.com/terms")}
./photos/src/components/CanvasReadbackBlockedDialog.tsx:                            href="https://ente.com/help/photos/faq/troubleshooting#thumbnails"
./photos/src/components/Upload.tsx:                    href="https://ente.com/help/photos/migration/from-google-photos/"
./photos/src/components/Sidebar.tsx:                                    href="https://ente.com/help/photos/features/sharing-and-collaboration/custom-domains/"
./photos/src/components/Sidebar.tsx:        () => openURL("https://ente.com/help/photos/"),
./photos/src/components/Sidebar.tsx:    const handleBlog = useCallback(() => openURL("https://ente.com/blog/"), []);
./photos/src/components/Sidebar.tsx:        () => initiateEmail("support@ente.com"),
./photos/src/components/Sidebar.tsx:                            <Tooltip title="support@ente.com">
./photos/src/pages/index.tsx:    // See: https://ente.com/help/self-hosting/installation/post-install/
./albums/src/public-album/page/PublicAlbumPage.tsx:                    // Only redirect to ente.com if this is NOT a custom/self-hosted instance
./albums/src/public-album/page/PublicAlbumPage.tsx:                        window.location.href = "https://ente.com";
./albums/src/public-album/page/PublicAlbumPage.tsx:                                <EnteLogoLink href="https://ente.com">
./albums/src/public-album/access/utils/external-links.ts:export const getEnteURL = (): string => "https://ente.com/get";
./albums/src/public-album/viewer/components/PublicAlbumSingleFileViewer.tsx:                                    href="https://ente.com"
./albums/src/public-album/viewer/lib/photoswipe.ts:                        window.open("https://ente.com", "_blank", "noopener");
./albums/src/public-album/upload/components/CanvasReadbackBlockedDialog.tsx:                            href="https://ente.com/help/photos/faq/troubleshooting#thumbnails"
./memories/src/components/MemoryViewer.tsx:                            href="https://ente.com"
./memories/src/components/MemoryViewer.tsx:                            href="https://ente.com/get"
./memories/src/components/MemoryViewer.tsx:                            href="https://ente.com"
./memories/src/components/MemoryViewer.tsx:                                href="https://ente.com/get"
./memories/src/components/LaneMemoryViewer.tsx:                            href="https://ente.com"
./memories/src/components/LaneMemoryViewer.tsx:                            href="https://ente.com/get"
./paste/src/features/paste/components/PasteFooter.tsx:                href="https://ente.com"
./paste/src/features/paste/components/PasteFooter.tsx:                    href="https://ente.com"
./paste/src/features/paste/components/PasteFooter.tsx:                    href="https://ente.com/locker"
./paste/src/features/paste/components/PasteFooter.tsx:                    href="https://ente.com/auth"
./share/src/components/file-share/FileShareView.tsx:                            href="https://ente.com/locker"
./share/src/pages/index.tsx: * - Root domain (/) redirects to ente.com/locker
./share/src/pages/index.tsx:            // Redirect to ente.com/locker for root path
./share/src/pages/index.tsx:            window.location.href = "https://ente.com/locker";
```
cc: @pinpox @nicegamer7

Edit: Also maybe worth adding a test or noting to manually test with `enteMainUrl` because https://github.com/NixOS/nixpkgs/pull/506182 slipped through fine.

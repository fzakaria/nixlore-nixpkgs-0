From: "MementoMortes" <MementoMortes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: weston: sddm not starting with weston 15.0.1
Date: Tue, 23 Jun 2026 01:14:25 +0000
Message-ID: <534411.c4774619242@nixpkgs.nixlore.dev>
In-Reply-To: <534411@nixpkgs.nixlore.dev>
References: <534411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534411#issuecomment-4774619242
X-GitHub-Login: MementoMortes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to your stack trace, the assertion is coming from `atomic_flip_handler` in [/main/libweston/backend-drm/kms.c](https://gitlab.freedesktop.org/wayland/weston/-/blob/main/libweston/backend-drm/kms.c).

This appears to be a different issue than the one you mentioned.

It probably helps if you can still provide your system log with the related messages. There might be some relevant logs before or after the crash.

If you can attach the JSON output of `drm_info -j` (get the package via `nix shell nixpkgs#drm_info` or `nix-shell -p drm_info` if necessary) it might help.

Also if you are open for experimentation, you can give it a shot with a newer kernel or graphics card driver, if available.

If I understand it correctly, the issue might not be related to weston itself but to kernel mode setting (KMS) so you might also want to try forcing a supported resolution and/or refresh rate for your monitor(s) and see if that helps.

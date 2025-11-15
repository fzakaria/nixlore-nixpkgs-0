From: "talex5" <talex5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop: fails to start ("Cannot create bo" with electron-38.4.0)
Date: Sat, 15 Nov 2025 18:50:21 +0000
Message-ID: <458132.c3536771615@nixpkgs.nixlore.dev>
In-Reply-To: <458132@nixpkgs.nixlore.dev>
References: <458132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458132#issuecomment-3536771615
X-GitHub-Login: talex5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is what's happening:

- My graphics card (amdgpu `gfx_v8`) doesn't support modifiers.
- Sway (via wlroots) decides to advertise support for the LINEAR modifier in this case: https://gitlab.freedesktop.org/wlroots/wlroots/-/blob/106f0f950639924d706df21f48545b09db8197ed/render/egl.c#L159
- element-desktop tries to create a LINEAR buffer, and gbm returns NULL as that isn't supported.

Looks like the fix is here: https://chromium.googlesource.com/chromium/src/+/e3790b49494f936a8246f5a991bf05d3d2d44d3a ("gbm_pixmap_wayland fallback to implicit modifier").
> wlroots-based compositor such as sway appears to always announce
MOD_INVALID and MOD_LINEAR. However, in reality some hardware driver
does not render to MOD_LINEAR, so we need to perform this fallback.

That commit removes the space from "format= " in the error log, and I do see the space in my logs above so I don't think I have this fix.

Update: I patched wlroots to remove that bit and now element-desktop starts.

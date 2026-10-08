From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_{4,6,7,8}: use `install_name_tool` to set rpath on Darwin
Date: Thu, 08 Oct 2026 13:42:45 +0000
Message-ID: <567430.r5457531283@nixpkgs.nixlore.dev>
In-Reply-To: <567430@nixpkgs.nixlore.dev>
References: <567430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567430#pullrequestreview-5457531283
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM.

Though I just noticed is that we may not need to manually append to rpath if we added it the soname to NEEDED in `preFixup` instead of `postFixup` as the generic NEEDED⇒RPATH fixup should work like it does for any other lib then.

Tangent: I feel like this should be some sort of generic fixup hook? Rust packages usually need the vulkan loader to be explicitly added to NEEDED too.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>

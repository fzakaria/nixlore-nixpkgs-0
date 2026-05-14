From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpi-imager: 2.0.6 -> 2.0.8
Date: Thu, 14 May 2026 17:31:09 +0000
Message-ID: <517346.c4453118893@nixpkgs.nixlore.dev>
In-Reply-To: <517346@nixpkgs.nixlore.dev>
References: <517346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517346#issuecomment-4453118893
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While attempting to get version 2.0.8 up and running, I added "libusb" and "CURL_LIBRARY_DIR" to the patch, and it got pretty big pretty fast. During debugging, i had to regenerate the patch multiple times and eventually got sick of it.

All we are really doing, is replacing `include` with `findPackage`. Thats a perfect fit for `substituteInPlace` because it is completely context-insensitive:  we simply need to replace `include` with `findPackage`, regardless of what lines precede or follow it. 

If we were to use a patch instead, it would fail every time the surrounding lines in `CMakeLists.txt` were modified, since patches are context-dependent. This is exactly what happened with the patch for version 2.0.6: it stopped working - not because the underlying logic had changed, but simply because the line numbers and context had shifted...

For context dependent changes like code edits, patches are perfect. But for simple search and replace edits, patches are a hell to maintain and break every time. That's what substitutions are perfect for in my opinion.

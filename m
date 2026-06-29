From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdrive: init at 4.0.4
Date: Mon, 29 Jun 2026 02:07:42 +0000
Message-ID: <536261.c4828351777@nixpkgs.nixlore.dev>
In-Reply-To: <536261@nixpkgs.nixlore.dev>
References: <536261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536261#issuecomment-4828351777
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I spent some time debugging this, here is what I found.

With the new browser login flow in place, kDrive does something that I find quite dirty: it creates a new desktop file on app startup in `~/.local/share/applications/kDrive.desktop` with the correct MIME type to handle the `kdrive://` scheme, and uses common tools like `update-desktop-database` and `xdg-mime` to register this new desktop file and the `x-scheme-handler`.

This is why you are seeing two kDrive entries in your application drawer: the desktop file created by the C++ build is named `kDrive_client.desktop`, not `kDrive.desktop`. Because of this naming, there are two distinct entries even if both entries point to the same binary.

Now, as for the fix, we have several solutions available:

1. Patch the source code to prevent it to create the desktop file at runtime (via a patch file to force return `true` from the `registerLoginRedirection` function)
2. Patch the source code so that the desktop file gets created at a location not scanned by XDG (i.e. `sed -i 's|local/share/applications|local/share/app-disabled|g' src/libcommonserver/utility/utility_linux.cpp`)
3. Add `desktop-file-utils` and `xdg-utils` to `buildInputs`

Note that with **1.** and **2.**, we would have to create a desktop file with the right MIME type using `copyDesktopItems` and `makeDesktopItem`.

I've tested **1.** and **3.**: both are working. I had issues with Google Chrome not being able to open the app, but my main browser being Firefox, there may be some further configuration needed on NixOS to make portals and custom scheme work correctly with Chrome.

IMO, the best bet is to go with solution **3.**, letting the app do its dirty hack to make the browser login flow work as expected and therefore not having to maintain even dirtier patches to upstream's source code.

I'll open a PR against your fork tomorrow so you can integrate those changes (and others) to this PR.

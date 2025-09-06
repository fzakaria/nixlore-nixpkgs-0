From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: canon-cups-ufr2: error when processing prints
Date: Sat, 06 Sep 2025 22:39:09 +0000
Message-ID: <440634.c3263263248@nixpkgs.nixlore.dev>
In-Reply-To: <440634@nixpkgs.nixlore.dev>
References: <440634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440634#issuecomment-3263263248
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which printer is that? You're accessing the printer over the network? I only have access to an iR1022 and an iR2022, both via USB, so my test coverage is pretty limited.

If something doesn't work without a good error message, it's usually because the driver tries to `dlopen()` some extra library that we didn't add to the dependencies, or access some file that is in an unusual location on NixOS.

Do you have a non-NixOS Linux system from which printing with the same driver works correctly? If so, try running `opensnoop` from bcc while printing a page and compare the output from NixOS and non-NixOS. That could help us find the missing file or library.

The log output you're seeing is a normal status message and not an error. The driver starts multiple processes that convert the files to a raster format (via ghostscript) and then send the raster data to the printer. The raster conversion is probably working fine, but the process sending the data is probably failing. I wouldn't be surprised if printing via USB worked. since that is working for me.

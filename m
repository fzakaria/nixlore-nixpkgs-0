From: "michelealbrigo" <michelealbrigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: canon-cups-ufr2: error when processing prints
Date: Wed, 10 Sep 2025 11:53:52 +0000
Message-ID: <440634.c3274615909@nixpkgs.nixlore.dev>
In-Reply-To: <440634@nixpkgs.nixlore.dev>
References: <440634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440634#issuecomment-3274615909
X-GitHub-Login: michelealbrigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which printer is that? You're accessing the printer over the network? I only have access to an iR1022 and an iR2022, both via USB, so my test coverage is pretty limited.
> 
> If something doesn't work without a good error message, it's usually because the driver tries to `dlopen()` some extra library that we didn't add to the dependencies, or access some file that is in an unusual location on NixOS.
> 
> Do you have a non-NixOS Linux system from which printing with the same driver works correctly? If so, try running `opensnoop` from bcc while printing a page and compare the output from NixOS and non-NixOS. That could help us find the missing file or library.
> 
> The log output you're seeing is a normal status message and not an error. The driver starts multiple processes that convert the files to a raster format (via ghostscript) and then send the raster data to the printer. The raster conversion is probably working fine, but the process sending the data is probably failing. I wouldn't be surprised if printing via USB worked. since that is working for me.

Ok, now I have a Debian 12 working and a Nixos unstable not working, both with their version of opensnoop (slight difference between the two, but shouldn't matter for our case).

I do not know the process name to filter opensnoop's output (which is very noisy), so I've tried to keep it on for a short time and run it as `opensnoop -x -n ufr2`. I see many more failures on nixos than on debian all of them with FD = -1 and ERR = 2. It almost looks like it's pointing to a different/nonexistent generation of Nixos, like if it didn't "get the memo" that the files it needs are now at a different path.

Let me know if the attached file rings any bell, and if you want me to provide some more specific output (this was the output of the above command line, right across cups trying to print a test page from the web UI at port 631), on Nixos.

[opensnoop-ufr2.txt](https://github.com/user-attachments/files/22254109/opensnoop-ufr2.txt)

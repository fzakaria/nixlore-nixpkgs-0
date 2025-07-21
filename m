From: "Verity-Freedom" <Verity-Freedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: My program still stuck at 0% after all the work and here's why (NixOs)
Date: Mon, 21 Jul 2025 07:19:50 +0000
Message-ID: <427078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427078
X-GitHub-Login: Verity-Freedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to create a global version of a program for all x86-64 Linux distros through one zip archive. I couldn't succeed with NixOs. Here's why.

[Here's this program](https://ipfs.io/ipfs/bafybeieqpu3f3g5ar755wxxwwvqz5ihhkeet4q74lapchquwdssl3cl264/AntiTor_linux_1.8.2.zip).

The changes made here were not included in upstream because NixOs did not react as expected. I invite everyone to check and confirm my words. Maybe I am still wrong.

Thank you very much @7c6f434c for all the help, I wouldn't have made it this far without you. I hope you'll take a look at it and maybe make some changes, because you're also a developer here. We discussed all this here https://github.com/NixOS/nixpkgs/issues/425977 but there were a lot of misunderstanding on my part firstly, so I closed the issue. I'm more confident now, so we can bring it up again.

The program is running by AntiTor.sh and should create a console window. It compiles well on both Linux and NixOs. The idea here is that the program uses fully portable dependencies, and should run identically on different systems, promoting determinism at the cost of a small increase in weight. With the very simple code
```
#!/usr/bin/env bash
cd tor
LD_LIBRARY_PATH=. ./ld-linux-x86-64.so.2 ./tor -f ../torrc.txt
```
And firstly, everything works well on NixOS. Torrc.txt is a configuration file. It calls binary transports and makes them use portable dependencies as well. In torrc.txt it says:

`ClientTransportPlugin webtunnel exec webtunnel.sh`

And in webtunnel.sh it says:
```
#!/usr/bin/env bash
LD_LIBRARY_PATH=. ./ld-linux-x86-64.so.2 ./webtunnel-client
```
There are a huge number of necessary dependencies inside.

https://github.com/user-attachments/assets/2149bd8f-a509-4346-aabc-8e017dd07f5c

On Linux Mint (which I currently use) it works correctly and calls two different ld-linux instances for fully portable shell configuration.
https://github.com/user-attachments/assets/05bfdac6-ce34-4620-8f3a-3e501dbe24ff

However, on NixOs it just doesn't work that way. It's calling first ld-linux-x86-64.so.2 (for tor, not wt-client), but not the second one. This causes the program to freeze at 0%. Due to the correct behavior on Linux Mint, it is obvious that this is a purely NixOs issue preventing correct portable deterministic universal deployment of programs. For some reason, dynamic dependencies are called for the first binary, but not for the second. This is the method that @7c6f434c, one of your developers, recommended to me.

https://github.com/user-attachments/assets/fd777399-dd74-418a-b549-9cb31ac5f834

One of my users sent me some links and said that they are related to the problem:

https://discourse.nixos.org/t/enabling-default-ld-library-search-path/58413
https://discourse.nixos.org/t/explain-how-do-system-c-libraries-and-headers-are-located/53669

As @7c6f434c previously said:

> In a sense, this script doesn't even go against the spirit of NixOS too much: you do make sure that all the dependencies are known, they are just vendored.

And I'll go with that. Moreover, I think this is a problem that needs fixing, and if it is a firm development decision, it is a bad decision. I just configured an existing program, applied a few patches, and came up with a concept that people liked. I can't rewrite all the code to use static dependencies, and I don't think that's something that can be asked of me or people like me. I also don't think that trying to rewrite absolutely every program in the world on NixOs so that their special versions run exclusively on it is rational. Universal deployment, if possible, is much simpler in nature and more in line with the KISS principle.

In the previous issue I suggested that the problem might be on the NixOs side, but I closed it as soon as I realized that things were not so clear-cut. Now I am 95% sure of it, and I hope for your close attention, maybe a fix is possible for this annoying inconvenience. Thanks for reading.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/427078

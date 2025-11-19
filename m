From: "Rukkhadevata123" <Rukkhadevata123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nautilus: artifacts and crash after update to mesa 25.3.0, also affects other GTK4 applications
Date: Wed, 19 Nov 2025 17:32:18 +0000
Message-ID: <463220.c3553895856@nixpkgs.nixlore.dev>
In-Reply-To: <463220@nixpkgs.nixlore.dev>
References: <463220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463220#issuecomment-3553895856
X-GitHub-Login: Rukkhadevata123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Title may be '[Mesa 25.3.0] GTK4 applications with Vulkan backend occasionally experience rendering issues, including UI freezes and graphical glitches'

I can also confirm the issue on Arch Linux (extra-testing repository) with Mesa 25.3.0.

On nixos 25.11, here is my gpu infomation:

https://github.com/user-attachments/assets/db4e5651-d994-43b8-af78-6d03ba06e92b

For example, when launching gnome-tweaks with `GSK_RENDERER=vulkan`, the application and shell become unresponsive for about 10 seconds, and menu switching is impossible.

https://github.com/user-attachments/assets/f0a749a1-8448-4b8c-9708-f7058d3045a6

https://github.com/user-attachments/assets/19b2ef52-51bb-4944-8de1-44019f48abdd

Some rendering issues:

https://github.com/user-attachments/assets/dbc069c6-0a93-4954-a061-518bb349ed7c

Similarly, gnome-console sometimes hangs on exit and freezes the entire shell temporarily.
A temporary workaround is to set `GSK_RENDERER=gl` before launching the application, or as system environment variable

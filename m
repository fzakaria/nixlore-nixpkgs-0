From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad-wayland: FreeCAD starts, but no 3D rendering (e.g. the part view remains blank white)
Date: Wed, 07 Jan 2026 21:31:48 +0000
Message-ID: <468456.c3720894452@nixpkgs.nixlore.dev>
In-Reply-To: <468456@nixpkgs.nixlore.dev>
References: <468456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468456#issuecomment-3720894452
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My strong suspicion is that the cause is cbe99de4f42aeb5f06aedbb1246d9ef40807845c [Backport release-25.11] linuxPackages.nvidiaPackages.production: 580.105.08 -> 580.119.02 (#470243). There are also confirmed reports of other applications failing to draw as of that version https://forums.developer.nvidia.com/t/picom-sometimes-doesnt-repaint-gtk-3-with-nvidia-driver-590-44-01/355216/6. The same bug number is cited for another issue that causes XFCE desktop blinking https://forums.developer.nvidia.com/t/580-release-feedback-discussion/341205/944. If I'm right, then 74c72d6db13b0d6311eeee89c2106a14cb01b1a8 is the most recent working nixpkgs commit for NVidia users.

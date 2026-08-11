From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gprojector: 3.1.0 -> 3.4.8 and unreadable text fix
Date: Tue, 11 Aug 2026 12:28:43 +0000
Message-ID: <451953.c5253153905@nixpkgs.nixlore.dev>
In-Reply-To: <451953@nixpkgs.nixlore.dev>
References: <451953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451953#issuecomment-5253153905
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so this should do it for the update and fixing the programs UI if you have a dark GTK theme but why is there an arbitrary JVM memory limit hardcoded into the package.nix for the default gprojector package? You will need more than 2000MiB of program memory when projecting any large earth images e.g. the the full resolution *Blue Marble: Next Generation* image from January from NASA is about 3GiB in PNG format and several times larger in uncompressed format in memory. When combining the full resolution tiles for that image, GIMP said that the the working document was using more than 100GiB at one point. Is it that the JVM sets a lower memory limit without this option? In that case I would opt for just setting the total system memory * 4 at runtime since RAM compression is a thing.

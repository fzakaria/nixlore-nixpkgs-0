From: "sujit-jaunjal" <sujit-jaunjal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] p7zip{,-rar}: swap build with symlinks to _7zz{,-rar}
Date: Mon, 07 Dec 2026 16:12:47 +0000
Message-ID: <511832.c7488248096@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832#issuecomment-7488248096
X-GitHub-Login: sujit-jaunjal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some urgency for this: six memory-safety bugs in p7zip were published today (CVE-2026-138296 and CVE-2026-139947 to CVE-2026-139951). Upstream 7-Zip fixed them long ago without advisories. Four affect 17.06 as packaged here: heap buffer overflows in the SquashFS and Qcow handlers, a heap read before the buffer in the DMG handler and a NULL dereference in the VHD handler, all reachable by listing a crafted file. 7zz is not affected.

If the switch to 7zz is still waiting on 7z.so, the four backports in https://github.com/p7zip-project/p7zip/pull/269 apply to 17.06 and could go in as patches in the meantime. I can open that PR if it helps.

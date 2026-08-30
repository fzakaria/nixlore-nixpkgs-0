From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/image/repart: flaky reproducibility with erofs and squashfs
Date: Sun, 30 Aug 2026 18:05:06 +0000
Message-ID: <552280.c5470369831@nixpkgs.nixlore.dev>
In-Reply-To: <552280@nixpkgs.nixlore.dev>
References: <552280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552280#issuecomment-5470369831
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does every mkfs tool support the dereferencing we need? If not, we would need some manual code to copy the closure to somewhere where we control the hard links in order to solve the problem completely, and at that point we might as well just optimize that copy with hard links and *not* dereference them to save space in the image.

From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: use a file again, just be smarter about it
Date: Fri, 13 Mar 2026 11:44:02 +0000
Message-ID: <499206.c4054513164@nixpkgs.nixlore.dev>
In-Reply-To: <499206@nixpkgs.nixlore.dev>
References: <499206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499206#issuecomment-4054513164
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, yeah, this is still wrong, because the file is persisted, so tmpfiles.d never overwrites it. It only ever worked with `f+` because the file was entirely overwritten because that's the only thing tmpfiles can do, which makes me think tmpfiles is the wrong tool for the job entirely.

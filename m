From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot-builder: Failure partway during shutil.copyfile leaves bad file that is not fixed on rerun
Date: Fri, 19 Sep 2025 00:05:21 +0000
Message-ID: <444066.c3310050212@nixpkgs.nixlore.dev>
In-Reply-To: <444066@nixpkgs.nixlore.dev>
References: <444066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444066#issuecomment-3310050212
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually a regression of sorts introduced by https://github.com/NixOS/nixpkgs/commit/f2ca99055823b3c2ce762ea2d4a315086a530c3d. While the the code makes bad assumptions on the surface level (every file that already exists has been written successfully), it did not actually assume that as all files were rewritten from scratch everytime (contrary to the intent of the code). So the bug fix has unearthed previously neutralized issues with systemd-boot-builder.

I have a simple fix finished locally, will test and propose it in the coming days.

cc @lheckemann

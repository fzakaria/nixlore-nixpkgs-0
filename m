From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $out/share/pixmaps isn't in line with freedesktop specification
Date: Tue, 07 Apr 2026 20:38:33 +0000
Message-ID: <428824.c4202065311@nixpkgs.nixlore.dev>
In-Reply-To: <428824@nixpkgs.nixlore.dev>
References: <428824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428824#issuecomment-4202065311
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it is true that `$out/share/pixmaps` does not strictly comply with the freedesktop specification, changing the installation path for 1024x1024 icons to `$out/share/icons/hicolor/1024x1024/apps` has essentially broken them everywhere. The root cause is that the `1024x1024/apps` directory does not currently exist in the `index.theme` of `hicolor-icon-theme`.

Before these changes, placing the icons in `pixmaps` allowed them to be displayed correctly in at least *some* environments. Now, after the move, they are invisible across *all* environments.

To clarify the number "~40 packages" I mentioned earlier: I was referencing the count from #497432, which shows the total number of packages currently placing icons in `1024x1024/apps`. While not all 40 are direct regressions from this specific series of commits, they are all impacted by this missing `index.theme` entry.

Personally, I am experiencing this regression in packages I actively use. For instance, `cherry-studio` (changed in #491209) and `venera` (changed in 3cc135d). Both of these packages displayed icons correctly before the changes, but fail to show anything now.

https://github.com/user-attachments/assets/7e449d5e-f30c-4bd3-a0b7-d98c8882154f

https://github.com/user-attachments/assets/42140548-75d2-47b9-a6ab-f645c2d2c5e1

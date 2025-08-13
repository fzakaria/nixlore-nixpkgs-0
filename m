From: "Vonsild" <Vonsild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maestral-gui: v1.9.4 thinks it is v1.9.3 and wants to update
Date: Wed, 13 Aug 2025 11:48:30 +0000
Message-ID: <433048.c3183493202@nixpkgs.nixlore.dev>
In-Reply-To: <433048@nixpkgs.nixlore.dev>
References: <433048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433048#issuecomment-3183493202
X-GitHub-Login: Vonsild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Investigation shows that `.config/autostart/maestral-maestral.desktop` has the line `Exec=/nix/store/bj53cya5wg1lmjywlwc9dygfdb204k22-maestral-qt-1.9.4/bin/maestral_qt --config-name maestral`. I assume that's the issue - linking directly to a specific store entry. I changed it to `Exec=maestral_qt --config-name maestral` and restarted my system. Everything seems to work, so I assume it will keep doing so, even after future updates.

Every day, I learn something new.

From: "steven-michaud" <steven-michaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Sat, 25 Oct 2025 19:07:55 +0000
Message-ID: <453372.c3447407844@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3447407844
X-GitHub-Login: steven-michaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Playing a hunch, I disabled the following two Nix services on my macOS 26.0.1 test VM. I thought they might somehow be interfering, and causing timing problems. No such luck. The crashes still happen.

```
sudo launchctl disable system/org.nixos.nix-daemon
sudo launchctl disable system/org.nixos.darwin-store
```

I then restarted my VM to make these changes take effect. In order for Nix to work, I needed to mount the `/nix` volume by hand:

```
sudo /usr/sbin/diskutil mount -mountPoint /nix [UUID]
```

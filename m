From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linearmouse: fix code signature and upgrade to 0.13.0
Date: Thu, 10 Dec 2026 13:47:06 +0000
Message-ID: <599877.r6281021537@nixpkgs.nixlore.dev>
In-Reply-To: <599877@nixpkgs.nixlore.dev>
References: <599877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599877#pullrequestreview-6281021537
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I built the app on `aarch64-darwin`.
I ran it successfully.

Before the fix I ran:

```bash
❯ OLD=$(nix-build ~/projects/nixpkgs -A linearmouse --no-out-link)/Applications/LinearMouse.app

❯ codesign --verify --deep --strict --verbose=2 "$OLD"
.../LinearMouse.app: a sealed resource is missing or invalid
In subcomponent: .../LaunchAtLoginHelper.app
file added: .../LaunchAtLoginHelper.app/Contents/Info.plist:com.apple.quarantine

❯ find "$OLD" -name '*:com.apple*'
/nix/store/dfxllnd8b9532irny523bv69qsj7ikk1-linearmouse-0.12.0/Applications/LinearMouse.app/Contents/Library/LoginItems/LaunchAtLoginHelper.app/Contents/Info.plist:com.apple.quarantine
```

after the fix:

```bash
APP=results/linearmouse-aarch64-darwin/Applications/LinearMouse.app

❯ codesign --verify --deep --strict --verbose=2 "$APP"
results/linearmouse-aarch64-darwin/Applications/LinearMouse.app: valid on disk
results/linearmouse-aarch64-darwin/Applications/LinearMouse.app: satisfies its Designated Requirement

❯ find "$APP" -name '*:com.apple*'
# returns nothing
```

Reviewed-by: naderhaj <naderhaj@users.noreply.github.com>

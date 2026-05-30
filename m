From: "rayhem" <rayhem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnissa-horizon-client: crashes with GLIBC_ABI_DT_X86_64_PLT not found when launched from GNOME desktop (regression in 26.05)
Date: Sat, 30 May 2026 21:41:49 +0000
Message-ID: <526135.c4584938603@nixpkgs.nixlore.dev>
In-Reply-To: <526135@nixpkgs.nixlore.dev>
References: <526135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526135#issuecomment-4584938603
X-GitHub-Login: rayhem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# (Claude-)suggested fix

The generated horizon-client.desktop (or the FHS wrapper script itself) should clear `LD_LIBRARY_PATH` before invoking the chroot. The minimal change to the desktop file:

```
Exec=env -u LD_LIBRARY_PATH %HORIZON_CLIENT_BIN% %u
```

Alternatively, `buildFHSEnv` could unset `LD_LIBRARY_PATH` in the wrapper it generates before entering the chroot environment, which would fix this class of issue for all FHS-wrapped packages. Whether that broader change is appropriate is a separate design question, but it would prevent recurrence any time the Nix session environment carries glibc-versioned paths.

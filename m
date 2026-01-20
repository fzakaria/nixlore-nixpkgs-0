From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 4.6.2 -> 4.6.3
Date: Tue, 20 Jan 2026 15:01:33 +0000
Message-ID: <481020.c3773319159@nixpkgs.nixlore.dev>
In-Reply-To: <481020@nixpkgs.nixlore.dev>
References: <481020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481020#issuecomment-3773319159
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I see from the logs the compilation succeeded but it crashed in the fixupPhase which is a bit weird.

```
Running phase: fixupPhase
Patching '/nix/store/9s0ln19v94r2axg444pi4a7l6017k347-wireshark-qt-4.6.3-dev/lib/pkgconfig/wireshark.pc' includedir to output /nix/store/9s0ln19v94r2axg444pi4a7l6017k347-wireshark-qt-4.6.3-dev
wrapping Qt applications in /nix/store/vmqmdn9lwpbdjvmnpyr728w0k44xnhvy-wireshark-qt-4.6.3/bin /nix/store/vmqmdn9lwpbdjvmnpyr728w0k44xnhvy-wireshark-qt-4.6.3/sbin /nix/store/vmqmdn9lwpbdjvmnpyr728w0k44xnhvy-wireshark-qt-4.6.3/libexec /nix/store/vmqmdn9lwpbdjvmnpyr728w0k44xnhvy-wireshark-qt-4.6.3/Applications
/nix/store/n4lgqnsbzr7m5i50csw6wa3z89q7s8zg-wrap-qt6-apps-hook/nix-support/setup-hook: line 80: 69662 Done                       find "$targetDir" ! -type d -executable -print0
     69663 Segmentation fault: 11     | while IFS= read -r -d '' file; do
    isELF "$file" || isMachO "$file" || continue; if [ -h "$file" ]; then
        target="$(readlink -e "$file")"; echo "wrapping $file -> $target"; rm "$file"; makeQtWrapper "$target" "$file";
    else
        if [ -f "$file" ]; then
            echo "wrapping $file"; wrapQtApp "$file";
        fi;
    fi;
done
```

Do someone with an access to a Darwin machine reproduce the issue?

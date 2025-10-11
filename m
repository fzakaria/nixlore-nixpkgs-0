From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Add /run/wrappers/bin to the script PATH. Some commands (e.g. smart) rely on being able to run sudo
Date: Sat, 11 Oct 2025 02:54:34 +0000
Message-ID: <450151.c3392831055@nixpkgs.nixlore.dev>
In-Reply-To: <450151@nixpkgs.nixlore.dev>
References: <450151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450151#issuecomment-3392831055
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @adamcstephens 
I've just pushed last version of the patch, and it seems to work now - I've rebuilt nixos with patched zfs package, and it works both for user account and running as root now.

```
nixos$ zpool status -c smart
....

          mirror-0                                                                      ONLINE       0     0     0
            ata-WDC_WD8003FRYZ-01JPDB1_7SJH7DSU-part2                                   ONLINE       0     0     0  PASSED    27         -        0         -       -         0         0        -
```

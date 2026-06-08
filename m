From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission_4-gtk: No GSettings schemas are installed on the system
Date: Mon, 08 Jun 2026 08:07:18 +0000
Message-ID: <529356.c4646619479@nixpkgs.nixlore.dev>
In-Reply-To: <529356@nixpkgs.nixlore.dev>
References: <529356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529356#issuecomment-4646619479
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/gnome 

Hello,

I fixed the issue locally by running wrapGApp on the gtk binary : 

```
    preFixup = ''
      echo "force wrapGApp run"
      for f in $(find $out/bin/ $out/libexec/ -type f -executable); do
        echo "$f"
        wrapGApp "$f"
      done
    '';
```

Why didn't the `wrapGAppsHook3` automatically run on builded binaries ?

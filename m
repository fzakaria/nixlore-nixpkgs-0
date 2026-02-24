From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: wrapGApps
Date: Tue, 24 Feb 2026 07:57:04 +0000
Message-ID: <472540.c3949872792@nixpkgs.nixlore.dev>
In-Reply-To: <472540@nixpkgs.nixlore.dev>
References: <472540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472540#issuecomment-3949872792
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding "\${gappsWrapperArgs[@]}" to qtWrapperArgs does not take effect, we should do 
```
  preFixup = ''
    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
  '';
```
instead.

However, i think this is not a real fix to https://github.com/NixOS/nixpkgs/issues/149812 https://github.com/NixOS/nixpkgs/issues/467783.

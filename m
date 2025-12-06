From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD: FreeCAD 1.0.2 crashes when opening any file dialog
Date: Sat, 06 Dec 2025 22:46:49 +0000
Message-ID: <467783.c3621322541@nixpkgs.nixlore.dev>
In-Reply-To: <467783@nixpkgs.nixlore.dev>
References: <467783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467783#issuecomment-3621322541
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect that this is the issue in the prior one shared: `dontWrapGApps = true;`

No, we wrap freecad as a qt app, `++ [ "\${gappsWrapperArgs[@]}" ];` was intended to add that flag.
@jyap808 however wrote `"\${prev.gappsWrapperArgs[@]}"` which obviously won't apply.

Not setting `dontWrapGApps = true` causes double wrapping, which technically works but is unnecessary overhead.

(Note the escape in `"\${"`)

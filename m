From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkcal: 0.7.32 -> 0.7.33
Date: Thu, 28 May 2026 12:59:47 +0000
Message-ID: <522919.c4564198024@nixpkgs.nixlore.dev>
In-Reply-To: <522919@nixpkgs.nixlore.dev>
References: <522919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522919#issuecomment-4564198024
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt6 build would need to be a separate package. Lomiri DE (Qt5 w/ some Qt6-ported apps) -> `lomiri-calendar-app` (Qt5) -> `qtorganizer-mkcal` (Qt5) -> `mkcal`. `qtorganizer-mkcal` has not been ported to Qt6 yet, and I'm not sure if mixing different KDE CalendarCore versions would go well… Don't have the energy to really mess with that right now.

Also, a Qt6 build fails on this tag:

```
mkcal> /build/source/src/alarmhandler.cpp:187:39: error: 'class QDateTime' has no member named 'toTime_t'
mkcal>   187 |         e.setTicker(alarmTime.toUTC().toTime_t());
```

Can be fixed with a [patch](https://github.com/sailfishos/mkcal/commit/defb0bdb3071f4ccad329159d061eedf8f3d5e29), but there are further commits fixing things on Qt6. Might be nicer to attempt this on the next release, or the one after.

Edit: There's also `qtpim` in the `buildInputs` here, where the Qt6 port is… I think technically *done*, but there's uncertainty about where to submit it to for continued maintenance. IDR why it's in the `buildInputs` here though, so it might not be necessary for *this* package… But `qtorganizer-mkcal` definitely needs it.

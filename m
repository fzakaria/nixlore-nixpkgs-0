From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ausweisapp: 2.4.0 -> 2.4.1
Date: Thu, 05 Feb 2026 10:02:57 +0000
Message-ID: <486659.c3852465942@nixpkgs.nixlore.dev>
In-Reply-To: <486659@nixpkgs.nixlore.dev>
References: <486659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486659#issuecomment-3852465942
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GUI window is not shown for me

I had the same issue, until I removed `$HOME/.cache/AusweisApp/`.

Afterwards, the GUI loads correctly.

```
default       2026.02.05 09:53:26.493 4136639 W (:0)                                                                       : QQmlApplicationEngine failed to load component
default       2026.02.05 09:53:26.493 4136639 W (/qt/qml/Governikus/Init/App.qml:186)                                      : qrc:/qt/qml/Governikus/Init/App.qml:186:2: Type ContentArea unavailable
default       2026.02.05 09:53:26.493 4136639 W (/qt/qml/Governikus/View/ContentArea.qml:129)                              : qrc:/qt/qml/Governikus/View/ContentArea.qml:129:3: Type OnboardingView unavailable
default       2026.02.05 09:53:26.494 4136639 W (/qt/qml/Governikus/OnboardingView/OnboardingView.qml:426)                 : qrc:/qt/qml/Governikus/OnboardingView/OnboardingView.qml:426:4: Cannot assign to non-existent property "secondaryButton"
```
Looks like Qt is messing up cached qml loading. Not sure what we can do to fix that.

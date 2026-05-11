From: "encode42" <encode42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modrith-app: JRE Error: Could not check Java version
Date: Mon, 11 May 2026 02:29:25 +0000
Message-ID: <518866.c4417120971@nixpkgs.nixlore.dev>
In-Reply-To: <518866@nixpkgs.nixlore.dev>
References: <518866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518866#issuecomment-4417120971
X-GitHub-Login: encode42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try using the "Detect" button in the app's settings -> Java installations tab? The wrapped package (`modrinth-app`) includes the relevant Java versions, but the Modrinth App may attempt to manage Java itself (since it was not designed with non-FHS systems or deterministic packages in mind). `modrinth-app-unwrapped` (which I assume you're referring to, `-wrapped` doesn't exist) doesn't include Java itself, as unwrapped packages consist only of what's required to run the package itself.

It's not possible to set these paths deterministically (as they're stored in the app's database file) but if the app's default behavior is to ignore system Java installations, that poses a usability issue for new installations on NixOS. I'll bring this up internally in case the process of adding some sort of mechanism to control this behavior externally isn't too difficult.

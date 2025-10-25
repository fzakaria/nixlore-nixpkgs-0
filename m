From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdfsam-basic: UncaughtExceptionLogger when Starting Application
Date: Sat, 25 Oct 2025 13:13:36 +0000
Message-ID: <453783.c3446690500@nixpkgs.nixlore.dev>
In-Reply-To: <453783@nixpkgs.nixlore.dev>
References: <453783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453783#issuecomment-3446690500
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I finally found out what's going (dotfiles, duh) on and can replicate the issue.

there is a local folder:
`/home/<home>/.java/.userPrefs/org/pdfsam`

which once populated effectively skips the `javafx.application.Platform$Preferences javafx.application.Platform.getPreferences()` method, so if it got populated successfully once, it will work even with the newer versions.

Fresh installs will, however, fail, as is your case.

Resolved by https://github.com/NixOS/nixpkgs/pull/455540.

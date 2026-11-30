From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio: fails to validate SDK
Date: Mon, 30 Nov 2026 08:15:21 +0000
Message-ID: <558397.c7272675033@nixpkgs.nixlore.dev>
In-Reply-To: <558397@nixpkgs.nixlore.dev>
References: <558397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558397#issuecomment-7272675033
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct, you can't use the SDK manager to do any changes. Instead change the `withSdk` configuration, which does require an IDE restart.

Android licenses are accepted with `config.android_sdk.accept_license = true;`.

The only problem I've had is that sometimes Android Studio doesn't recognise changes to the SDKs installed because it caches the location. I can't recall if cleaning the caches worked last time but I've otherwise had to edit/remove `~/.config/Google/AndroidStudio[version]/options/jdk.table.xml`

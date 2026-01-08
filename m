From: "mb-dbc-dk" <mb-dbc-dk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm-ce: Do not move the JDK `release` file to `share/`
Date: Thu, 08 Jan 2026 05:56:27 +0000
Message-ID: <468293.c3722114437@nixpkgs.nixlore.dev>
In-Reply-To: <468293@nixpkgs.nixlore.dev>
References: <468293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468293#issuecomment-3722114437
X-GitHub-Login: mb-dbc-dk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I concur with the fix, of not moving `release` into the `share` folder.

I've hit the snag when using a maven plugin, that resulted in these exceptions (from the stack trace):
```
java.lang.IllegalStateException: Failed to init packages for /nix/store/1ywfss0i4rpdiyzydvqd43ahsjvq2jk6-graalvm-ce-25.0.0/lib/jrt-fs.jar
Caused by: java.nio.file.NoSuchFileException: /nix/store/1ywfss0i4rpdiyzydvqd43ahsjvq2jk6-graalvm-ce-25.0.0/release
```
My quick temporary "hammer fix" was to move `share/release` to `release`. This fixed the issue.

And I agree that the `JAVA_HOME` is set as the JDK expects it (the folder containing bin, lib, jmod, conf et.al.  --- any other location and javadoc will fail).

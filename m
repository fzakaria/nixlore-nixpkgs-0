From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ausweisapp: 2.4.0 -> 2.4.1
Date: Thu, 05 Feb 2026 15:59:31 +0000
Message-ID: <486659.c3854571438@nixpkgs.nixlore.dev>
In-Reply-To: <486659@nixpkgs.nixlore.dev>
References: <486659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486659#issuecomment-3854571438
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found two possible workarounds.

A temporary fix on the CLI is to set the [QML_DISABLE_DISK_CACHE](https://doc.qt.io/qt-6/qmldiskcache.html#:~:text=Description-,QML_DISABLE_DISK_CACHE,-Disables%20the%20disk) environment variable, to disable the caching. 

Another way to fix this at build time, is removing the [NO_CACHEGEN](https://doc.qt.io/qt-6/qt-add-qml-module.html#adding-sources-and-resources-to-the-module) argument in the following files:

https://github.com/Governikus/AusweisApp/blob/2.4.1/src/ui/qml/CMakeLists.txt#L52
https://github.com/Governikus/AusweisApp/blob/2.4.1/src/ui/qml/modules/CMakeLists.txt#L117

If I understand it correctly, this builds the cache during compile-time, which leaves the `qmlcache` folder at runtime nearly empty and the GUI loads properly.

I will create a PR with this fix soon.

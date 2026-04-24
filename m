From: "praseodym" <praseodym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qmake: Searches for qmlcachegen in the wrong directory
Date: Fri, 24 Apr 2026 07:40:12 +0000
Message-ID: <486645.c4311484809@nixpkgs.nixlore.dev>
In-Reply-To: <486645@nixpkgs.nixlore.dev>
References: <486645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486645#issuecomment-4311484809
X-GitHub-Login: praseodym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using CXX-Qt to build Qt applications in Rust requires using qmake, from [Building with Cargo - CXX-Qt Documentation](https://kdab.github.io/cxx-qt/book/getting-started/4-cargo-executable.html):

> In order for CXX-Qt to work, the `qmake` executable must be located. This is because CXX-Qt relies on `qmake` to locate the necessary Qt libraries and header files on your system.

My cargo build currently fails with:

`
Could not find qmlcachegen: Failed to find qmlcachegen, tried: ["/nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/libexec/qmlcachegen", "/nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/libexec/qmlcachegen", "/nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/bin/qmlcachegen", "/nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/bin/qmlcachegen", "/nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/libexec/qmlcachegen", "/nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/libexec/qmlcachegen", "/nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/bin/qmlcachegen", "/nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/bin/qmlcachegen"]
`

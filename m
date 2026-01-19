From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akonadi: set MYSQLD_EXECUTABLE in extraCmakeFlags for mysql backend
Date: Mon, 19 Jan 2026 17:07:25 +0000
Message-ID: <481566.c3769402745@nixpkgs.nixlore.dev>
In-Reply-To: <481566@nixpkgs.nixlore.dev>
References: <481566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481566#issuecomment-3769402745
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is related to an issue in our mariadb package.

https://github.com/KDE/akonadi/blob/0f6c30389d750e7cbc9dafb4dde6bb4b0559be88/CMakeLists.txt#L208-L222

At build time it tries to find it with the right name:

```
find_program(
    MYSQLD_EXECUTABLE
    NAMES
        mariadbd
        mysqld
    PATHS
        …/lots/of/fhs/paths…
    DOC "The mariadbd or mysqld executable path. ONLY needed at runtime"
)
```

If that's empty it tries to find it at runtime instead, and that runtime fallback was using the wrong name. It was fixed recently in https://github.com/KDE/akonadi/commit/07c4196d0a4f90dd56abd80afc870e2196b8505c We could backport the fix instead if we prefer it looking at runtime.

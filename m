From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doublecmd: add libssh2 support
Date: Thu, 12 Nov 2026 09:36:33 +0000
Message-ID: <586971.c6820038973@nixpkgs.nixlore.dev>
In-Reply-To: <586971@nixpkgs.nixlore.dev>
References: <586971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586971#issuecomment-6820038973
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macOS the original patch obviously wasn't working:

https://github.com/user-attachments/assets/d98229d7-47b8-48d0-8e9b-4f1b00d3898c

Let's just make branches in `postPatch` same as in `installPhase`:
```Nix
  postPatch = ''
    patchShebangs build.sh
    substituteInPlace build.sh \
      --replace-warn '$(which lazbuild)' '"${lazarus}/bin/lazbuild --lazarusdir=${lazarus}/share/lazarus"'

    ${
      if stdenv.hostPlatform.isDarwin then
        ''
          patchShebangs install/darwin/install.sh

          # Double Commander saves this default into the user's configuration, so use
          # the symlink installed next to the executable instead of a store path.
          substituteInPlace src/platform/lua.pas \
            --replace-fail "LuaDLL = 'liblua5.1.dylib';" "LuaDLL = '%COMMANDER_PATH%/liblua.dylib';"
          substituteInPlace plugins/wfx/ftp/src/sftp/libssh.pas \
            --replace-fail "'libssh2.dylib'" "'${lib.getLib libssh2}/lib/libssh2.dylib'"
        ''
      else
        ''
          patchShebangs install/linux/install.sh
          substituteInPlace install/linux/install.sh \
            --replace-warn '$DC_INSTALL_PREFIX/usr' '$DC_INSTALL_PREFIX'

          # Same as on Darwin: use the symlink installed next to the executable.
          substituteInPlace src/platform/lua.pas \
            --replace-fail "LuaDLL = 'liblua5.1.so.0';" "LuaDLL = '%COMMANDER_PATH%/liblua.so';"
          substituteInPlace plugins/wfx/ftp/src/sftp/libssh.pas \
            --replace-fail "'libssh2.so.1'" "'${lib.getLib libssh2}/lib/libssh2.so.1'"
        ''
    }
  '';
```
It works:

https://github.com/user-attachments/assets/e4a6baf5-82cb-4d75-8005-e1e33dc10d6d

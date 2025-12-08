From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: showtime
Date: Mon, 08 Dec 2025 21:44:37 +0000
Message-ID: <469081.c3629129084@nixpkgs.nixlore.dev>
In-Reply-To: <469081@nixpkgs.nixlore.dev>
References: <469081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469081#issuecomment-3629129084
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the problem is somewhere in our package.nix and not in upstream's meson files, because at least debian ships .pyc artifacts.

```
root@b853018a7f00:/# cat /etc/os-release 
PRETTY_NAME="Debian GNU/Linux 13 (trixie)"
NAME="Debian GNU/Linux"
VERSION_ID="13"
VERSION="13 (trixie)"
VERSION_CODENAME=trixie
DEBIAN_VERSION_FULL=13.2
ID=debian
HOME_URL="https://www.debian.org/"
SUPPORT_URL="https://www.debian.org/support"
BUG_REPORT_URL="https://bugs.debian.org/"
root@b853018a7f00:/# find /usr/lib/python3/dist-packages/showtime
/usr/lib/python3/dist-packages/showtime
/usr/lib/python3/dist-packages/showtime/logging
/usr/lib/python3/dist-packages/showtime/logging/color_log_formatter.py
/usr/lib/python3/dist-packages/showtime/logging/session_file_handler.py
/usr/lib/python3/dist-packages/showtime/logging/setup.py
/usr/lib/python3/dist-packages/showtime/logging/__pycache__
/usr/lib/python3/dist-packages/showtime/logging/__pycache__/color_log_formatter.cpython-313.pyc
/usr/lib/python3/dist-packages/showtime/logging/__pycache__/session_file_handler.cpython-313.pyc
/usr/lib/python3/dist-packages/showtime/logging/__pycache__/setup.cpython-313.pyc
/usr/lib/python3/dist-packages/showtime/__init__.py
/usr/lib/python3/dist-packages/showtime/application_delegate.py
/usr/lib/python3/dist-packages/showtime/drag_overlay.py
/usr/lib/python3/dist-packages/showtime/main.py
/usr/lib/python3/dist-packages/showtime/messenger.py
/usr/lib/python3/dist-packages/showtime/mpris.py
/usr/lib/python3/dist-packages/showtime/play.py
/usr/lib/python3/dist-packages/showtime/shared.py
/usr/lib/python3/dist-packages/showtime/utils.py
/usr/lib/python3/dist-packages/showtime/window.py
/usr/lib/python3/dist-packages/showtime/__pycache__
/usr/lib/python3/dist-packages/showtime/__pycache__/__init__.cpython-313.pyc
/usr/lib/python3/dist-packages/showtime/__pycache__/application_delegate.cpython-313.pyc
/usr/lib/python3/dist-packages/showtime/__pycache__/drag_overlay.cpython-313.pyc
/usr/lib/python3/dist-packages/showtime/__pycache__/main.cpython-313.pyc
/usr/lib/python3/dist-packages/showtime/__pycache__/messenger.cpython-313.pyc
/usr/lib/python3/dist-packages/showtime/__pycache__/mpris.cpython-313.pyc
/usr/lib/python3/dist-packages/showtime/__pycache__/play.cpython-313.pyc
/usr/lib/python3/dist-packages/showtime/__pycache__/shared.cpython-313.pyc
/usr/lib/python3/dist-packages/showtime/__pycache__/utils.cpython-313.pyc
/usr/lib/python3/dist-packages/showtime/__pycache__/window.cpython-313.pyc
root@b853018a7f00:/#
```

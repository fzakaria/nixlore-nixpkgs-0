From: "TheStachelfisch" <TheStachelfisch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: 2.3.1 -> 2.3.2
Date: Fri, 20 Feb 2026 13:04:07 +0000
Message-ID: <480799.c3934347551@nixpkgs.nixlore.dev>
In-Reply-To: <480799@nixpkgs.nixlore.dev>
References: <480799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480799#issuecomment-3934347551
X-GitHub-Login: TheStachelfisch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just did more digging and Orca Slicer forces the environment variable GDK_BACKEND to always be x11. 
I patched Orca Slicer to not replace the environment variable and it launches with Wayland but has lots of issues like the viewport being placed incorrectly and ui elements not showing up.

So this seems more like an issue with the outdated wxWidgets version it uses. Until that is fixed I don't think there is much hope running Orca Slicer natively on Wayland and running Orca Slicer on XWayland with EGL and Nvidia GPUs. EGL and XWayland works fine on AMD with MESA except the typical scaling issues.

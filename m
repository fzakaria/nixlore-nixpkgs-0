From: =?utf-8?q?Leon_Schwarz=C3=A4ugl?= <leon.schwarzaeugl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vte: fix build for x86_64-linux
Date: Thu, 21 May 2026 19:28:42 +0000
Message-ID: <522768.patch.448fcca1aa34@nixpkgs.nixlore.dev>
In-Reply-To: <522768@nixpkgs.nixlore.dev>
References: <522768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522768/commits/448fcca1aa34368fe4d6215689de959308740354
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude (Opus 4.7)
---
 ...vte-0005-expose-function-for-getting-the-selected-text.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/terminal-emulators/termite/vte-ng-modified-patches/vte-0005-expose-function-for-getting-the-selected-text.patch b/pkgs/applications/terminal-emulators/termite/vte-ng-modified-patches/vte-0005-expose-function-for-getting-the-selected-text.patch
index fe04434f4a2c..f8e2bfc6a92b 100644
--- a/pkgs/applications/terminal-emulators/termite/vte-ng-modified-patches/vte-0005-expose-function-for-getting-the-selected-text.patch
+++ b/pkgs/applications/terminal-emulators/termite/vte-ng-modified-patches/vte-0005-expose-function-for-getting-the-selected-text.patch
@@ -21,7 +21,7 @@
 +vte_terminal_get_selection(VteTerminal *terminal) noexcept
 +{
 +	g_return_val_if_fail(VTE_IS_TERMINAL(terminal), NULL);
-+	return g_strdup (IMPL(terminal)->m_selection[vte::to_integral(vte::platform::ClipboardType::PRIMARY)]->str);
++	return g_strdup (IMPL(terminal)->m_selection[std::to_underlying(vte::platform::ClipboardType::PRIMARY)]->str);
 +}
 +
  /**

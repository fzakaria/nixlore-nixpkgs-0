From: "kaikundrat" <340632580+kaikundrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pdfmm: vendor Brazilian Portuguese translation patch
Date: Mon, 30 Nov 2026 19:50:22 +0000
Message-ID: <595760.patch.32362337a26e@nixpkgs.nixlore.dev>
In-Reply-To: <595760@nixpkgs.nixlore.dev>
References: <595760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595760/commits/32362337a26e65d6f48ec74a9620397a824acb62
X-GitHub-Login: kaikundrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfmm/package.nix |  7 ++---
 pkgs/by-name/pd/pdfmm/pt-br.patch | 49 +++++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/pd/pdfmm/pt-br.patch

diff --git a/pkgs/by-name/pd/pdfmm/package.nix b/pkgs/by-name/pd/pdfmm/package.nix
index 102709046dba..da2eab6603f6 100644
--- a/pkgs/by-name/pd/pdfmm/package.nix
+++ b/pkgs/by-name/pd/pdfmm/package.nix
@@ -28,11 +28,8 @@ resholve.mkDerivation (finalAttrs: {
       url = "https://github.com/jpfleury/pdfmm/commit/31936e4c689ba1e10e0881f1c89bd9b201dfcf04.patch?full_index=1";
       hash = "sha256-iXEbn70X8Q7LDLeMbRAXSG3PlWSQhZS58ozDfsw0WLQ=";
     })
-    (fetchpatch2 {
-      name = "add-brazilian-portuguese.patch";
-      url = "https://github.com/jpfleury/pdfmm/commit/21cdc2167b3cd9e214d392a0f353391d19c83a71.patch?full_index=1";
-      hash = "sha256-VuSdyNYul8fewI4F2pjsYn7S0p93MYioSfXbxevVZXY=";
-    })
+    # brazilian portuguese translation, not yet merged upstream: https://github.com/jpfleury/pdfmm/pull/6
+    ./pt-br.patch
   ];
 
   dontBuild = true;
diff --git a/pkgs/by-name/pd/pdfmm/pt-br.patch b/pkgs/by-name/pd/pdfmm/pt-br.patch
new file mode 100644
index 000000000000..3366e205ddba
--- /dev/null
+++ b/pkgs/by-name/pd/pdfmm/pt-br.patch
@@ -0,0 +1,49 @@
+From 21cdc2167b3cd9e214d392a0f353391d19c83a71 Mon Sep 17 00:00:00 2001
+From: Ray Denner <raydenner@proton.me>
+Date: Sat, 10 Oct 2026 11:56:01 -0300
+Subject: [PATCH] Add Brazilian Portuguese translation
+
+---
+ pdfmm | 29 +++++++++++++++++++++++++++++
+ 1 file changed, 29 insertions(+)
+
+diff --git a/pdfmm b/pdfmm
+index b2d02c238a61550749192708d139423b6f45a805..2b7f2bc6fd0d9ceca8f4f37f8150062d354875bc 100755
+--- a/pdfmm
++++ b/pdfmm
+@@ -116,6 +116,35 @@ if [[ $code_langue == de ]]; then
+ 	msg[TITRE_RESULTATS]="Ergebnis"
+ fi
+ 
++########################################
++## @subtitle Português (Brasil)
++########################################
++
++if [[ $code_langue == pt ]]; then
++        msg[ERR_ZENITY]="Instale o zenity."
++        msg[ERR_GS]="Instale o ghostscript."
++        msg[ERR_SED]="Instale o sed."
++        msg[TITRE_SELECTION]="Selecione os arquivos PDF cujo tamanho deve ser reduzido"
++        msg[ERR_SELECTION]="Nenhum arquivo PDF selecionado."
++        msg[ERR_TMP]="Não foi possível criar um arquivo temporário."
++        msg[ERR_DOSSIER]="Não foi possível criar a pasta: %s"
++        msg[ERR_DEPLACER]="Não foi possível mover o arquivo: %s => %s"
++        msg[TITRE_FICHIER]="=========================\n%s. Arquivo %s\n========================="
++        msg[ERR_FICHIER]="Este arquivo não existe ou não pode ser utilizado."
++        msg[FICHIER_EXISTE_QUESTION]="O arquivo já existe:\n%s\n\nDeseja substituí-lo?"
++        msg[FICHIER_EXISTE]="O arquivo já existe: %s"
++        msg[EN_COURS]="Reduzindo o tamanho do arquivo..."
++        msg[ERR_REDUCTION]="Erro ao reduzir o tamanho do arquivo."
++        msg[FICHIER_OPTIMISE]="Arquivo otimizado: %s"
++        msg[STATS]="Estatísticas:\n- tamanho original: %s\n- tamanho reduzido: %s\n- porcentagem de otimização: %s %%"
++        msg[UNIT_0]="B"
++        msg[UNIT_1]="KiB"
++        msg[UNIT_2]="MiB"
++        msg[UNIT_3]="GiB"
++        msg[PROP_SIZE_B]="(%s B)"
++        msg[TITRE_RESULTATS]="Resultados"
++fi
++
+ ################################################################################
+ ## @title Fonctions
+ ################################################################################

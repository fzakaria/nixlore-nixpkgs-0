From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] libomxil-bellagio: remove
Date: Sat, 02 May 2026 12:15:12 +0000
Message-ID: <515858.patch.5e8be36cb1ae@nixpkgs.nixlore.dev>
In-Reply-To: <515858@nixpkgs.nixlore.dev>
References: <515858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515858/commits/5e8be36cb1ae3c2e51bded332141cb0e018597f7
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unmaintained upstream for over 15 years and dropped by Debian 13. It has no maintainers and no dependants in nixpkgs. Keeping it building required ongoing workarounds for newer toolchains.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 .../li/libomxil-bellagio/fedora-fixes.patch   | 199 ------------------
 .../li/libomxil-bellagio/fno-common.patch     |  32 ---
 pkgs/by-name/li/libomxil-bellagio/package.nix |  54 -----
 pkgs/top-level/aliases.nix                    |   1 +
 4 files changed, 1 insertion(+), 285 deletions(-)
 delete mode 100644 pkgs/by-name/li/libomxil-bellagio/fedora-fixes.patch
 delete mode 100644 pkgs/by-name/li/libomxil-bellagio/fno-common.patch
 delete mode 100644 pkgs/by-name/li/libomxil-bellagio/package.nix

diff --git a/pkgs/by-name/li/libomxil-bellagio/fedora-fixes.patch b/pkgs/by-name/li/libomxil-bellagio/fedora-fixes.patch
deleted file mode 100644
index 2ae3c3c871c5..000000000000
--- a/pkgs/by-name/li/libomxil-bellagio/fedora-fixes.patch
+++ /dev/null
@@ -1,199 +0,0 @@
-When libomxdynamicloader.so is loaded, it complains that RM_Deinit can't be resolved.
-Link explicitly against omxil-bellagio so that ld.so can find the reference.
-
-Signed-off-by: Qais Yousef <qais.yousef@imgtec.com>
-
---- bellagio-0.9.3/src/dynamic_loader/Makefile.am.old	2012-03-23 15:07:47.379021034 +0000
-+++ bellagio-0.9.3/src/dynamic_loader/Makefile.am	2012-03-23 15:08:47.563034818 +0000
-@@ -3,7 +3,7 @@
- omxdynamicloader_LTLIBRARIES = libomxdynamicloader.la
- libomxdynamicloader_la_SOURCES = ste_dynamic_component_loader.c ste_dynamic_component_loader.h
- 
--libomxdynamicloader_la_LDFLAGS =
-+libomxdynamicloader_la_LDFLAGS = -L$(abs_top_srcdir)/src/.libs -lomxil-bellagio
- libomxdynamicloader_la_CFLAGS = -I$(top_srcdir)/include \
- 			-I$(top_srcdir)/src \
- 			-I$(top_srcdir)/src/base \
-Fix dependency issue to allow parallel build
-
-Signed-off-by: Qais Yousef <qais.yousef@imgtec.com>
-
-Index: bellagio-0.9.3/src/Makefile.am
-===================================================================
---- bellagio-0.9.3.orig/src/Makefile.am
-+++ bellagio-0.9.3/src/Makefile.am
-@@ -8,6 +8,7 @@ omxregister_bellagio_SOURCES = omxregist
- omxregister_bellagio_CFLAGS = -DOMXILCOMPONENTSPATH=\"$(plugindir)/\" \
- 			      -I$(top_srcdir)/include
- omxregister_bellagio_LDFLAGS = -lomxil-bellagio -L$(builddir)
-+omxregister_bellagio_DEPENDENCIES = libomxil-bellagio.la
- 
- lib_LTLIBRARIES = libomxil-bellagio.la
- libomxil_bellagio_la_SOURCES = component_loader.h \
-We always access globalComponentList[] at indexComponent=-1 which causes a
-segfault. Use i as the index instead.
-
-Signed-off-by: Qais Yousef <qais.yousef@imgtec.com>
-
---- bellagio-0.9.3/src/omx_reference_resource_manager.c.old	2012-03-13 10:15:25.743940980 +0000
-+++ bellagio-0.9.3/src/omx_reference_resource_manager.c	2012-03-13 10:18:02.201971009 +0000
-@@ -485,7 +485,6 @@
- OMX_ERRORTYPE RM_removeFromWaitForResource(OMX_COMPONENTTYPE *openmaxStandComp) {
- 	omx_base_component_PrivateType* omx_base_component_Private;
- 	int i = 0;
--	int indexComponent = -1;
- 
- 	DEBUG(DEB_LEV_FUNCTION_NAME, "In %s\n", __func__);
- 	omx_base_component_Private = (omx_base_component_PrivateType*)openmaxStandComp->pComponentPrivate;
-@@ -493,16 +492,13 @@
- 	while(listOfcomponentRegistered[i].component_name != NULL ) {
- 		if (!strcmp(listOfcomponentRegistered[i].component_name, omx_base_component_Private->name)) {
- 			// found component in the list of the resource manager
--			removeElemFromList(&globalComponentList[indexComponent], openmaxStandComp);
--			break;
-+			removeElemFromList(&globalComponentList[i], openmaxStandComp);
-+			DEBUG(DEB_LEV_FUNCTION_NAME, "Out of %s\n", __func__);
-+			return OMX_ErrorNone;
- 		}
- 		i++;
- 	}
--	if (indexComponent <0) {
--		// No resource to be handled
--		DEBUG(DEB_LEV_ERR, "In %s No resource to be handled\n", __func__);
--		return OMX_ErrorNone;
--	}
--	DEBUG(DEB_LEV_FUNCTION_NAME, "Out of %s\n", __func__);
-+	// No resource to be handled
-+	DEBUG(DEB_LEV_ERR, "In %s No resource to be handled\n", __func__);
- 	return OMX_ErrorNone;
- }
- OMX_INDEXTYPE/OMX_INDEXVENDORTYPE in one switch
- src/base/omx_base_component.c |   54 ++++++++++++++++++++++-------------------
- 1 files changed, 29 insertions(+), 25 deletions(-)
---- a/src/base/omx_base_component.c	
-+++ a/src/base/omx_base_component.c	
-@@ -915,14 +915,6 @@ OSCL_EXPORT_REF OSCL_EXPORT_REF OMX_ERRORTYPE omx_base_component_GetParameter(
-     return OMX_ErrorBadParameter;
-   }
-   switch(nParamIndex) {
--  case OMX_IndexParameterThreadsID:
--	    if ((err = checkHeader(ComponentParameterStructure, sizeof(OMX_PARAM_BELLAGIOTHREADS_ID))) != OMX_ErrorNone) {
--	      break;
--	    }
--	  threadID = (OMX_PARAM_BELLAGIOTHREADS_ID *)ComponentParameterStructure;
--	  threadID->nThreadBufferMngtID = omx_base_component_Private->bellagioThreads->nThreadBufferMngtID;
--	  threadID->nThreadMessageID = omx_base_component_Private->bellagioThreads->nThreadMessageID;
--	  break;
-   case OMX_IndexParamAudioInit:
-   case OMX_IndexParamVideoInit:
-   case OMX_IndexParamImageInit:
-@@ -988,28 +980,40 @@ OSCL_EXPORT_REF OSCL_EXPORT_REF OMX_ERRORTYPE omx_base_component_GetParameter(
-       }
-     }
-     break;
--  case OMX_IndexVendorCompPropTunnelFlags:
--    pPropTunnelSetup = (OMX_VENDOR_PROP_TUNNELSETUPTYPE*)ComponentParameterStructure;
-+  default:
-+    /* additional switch statement for extended OMX_INDEXTYPE */
-+    switch((OMX_INDEXVENDORTYPE) nParamIndex) {
-+    case OMX_IndexParameterThreadsID:
-+        if ((err = checkHeader(ComponentParameterStructure, sizeof(OMX_PARAM_BELLAGIOTHREADS_ID))) != OMX_ErrorNone) {
-+          break;
-+        }
-+      threadID = (OMX_PARAM_BELLAGIOTHREADS_ID *)ComponentParameterStructure;
-+      threadID->nThreadBufferMngtID = omx_base_component_Private->bellagioThreads->nThreadBufferMngtID;
-+      threadID->nThreadMessageID = omx_base_component_Private->bellagioThreads->nThreadMessageID;
-+      break;
-+    case OMX_IndexVendorCompPropTunnelFlags:
-+      pPropTunnelSetup = (OMX_VENDOR_PROP_TUNNELSETUPTYPE*)ComponentParameterStructure;
- 
--    if (pPropTunnelSetup->nPortIndex >= (omx_base_component_Private->sPortTypesParam[OMX_PortDomainAudio].nPorts +
--                                         omx_base_component_Private->sPortTypesParam[OMX_PortDomainVideo].nPorts +
--                                         omx_base_component_Private->sPortTypesParam[OMX_PortDomainImage].nPorts +
--                                         omx_base_component_Private->sPortTypesParam[OMX_PortDomainOther].nPorts)) {
-+      if (pPropTunnelSetup->nPortIndex >= (omx_base_component_Private->sPortTypesParam[OMX_PortDomainAudio].nPorts +
-+                                           omx_base_component_Private->sPortTypesParam[OMX_PortDomainVideo].nPorts +
-+                                           omx_base_component_Private->sPortTypesParam[OMX_PortDomainImage].nPorts +
-+                                           omx_base_component_Private->sPortTypesParam[OMX_PortDomainOther].nPorts)) {
- 
--      DEBUG(DEB_LEV_ERR,"In %s OMX_IndexVendorCompPropTunnelFlags nPortIndex=%d Line=%d \n",
--          __func__,(int)pPropTunnelSetup->nPortIndex,__LINE__);
-+        DEBUG(DEB_LEV_ERR,"In %s OMX_IndexVendorCompPropTunnelFlags nPortIndex=%d Line=%d \n",
-+            __func__,(int)pPropTunnelSetup->nPortIndex,__LINE__);
- 
--      return OMX_ErrorBadPortIndex;
--    }
-+        return OMX_ErrorBadPortIndex;
-+      }
- 
--    pPort = omx_base_component_Private->ports[pPropTunnelSetup->nPortIndex];
-+      pPort = omx_base_component_Private->ports[pPropTunnelSetup->nPortIndex];
- 
--    pPropTunnelSetup->nTunnelSetup.nTunnelFlags  = pPort->nTunnelFlags;
--    pPropTunnelSetup->nTunnelSetup.eSupplier     = pPort->eBufferSupplier;
--    break;
--  default:
--    err = OMX_ErrorUnsupportedIndex;
--    break;
-+      pPropTunnelSetup->nTunnelSetup.nTunnelFlags  = pPort->nTunnelFlags;
-+      pPropTunnelSetup->nTunnelSetup.eSupplier     = pPort->eBufferSupplier;
-+      break;
-+    default:
-+      err = OMX_ErrorUnsupportedIndex;
-+      break;
-+    }
-   }
-   DEBUG(DEB_LEV_FUNCTION_NAME, "Out of %s for component %p\n", __func__, hComponent);
-   return err;
-diff -up libomxil-bellagio-0.9.3/Makefile.am.nodoc libomxil-bellagio-0.9.3/Makefile.am
---- libomxil-bellagio-0.9.3/Makefile.am.nodoc	2011-01-12 08:53:26.000000000 +0100
-+++ libomxil-bellagio-0.9.3/Makefile.am	2012-04-23 13:46:15.410823381 +0200
-@@ -7,7 +7,6 @@ EXTRA_DIST = libomxil-bellagio.spec
- pkgconfigdir = $(libdir)/pkgconfig
- pkgconfig_DATA = libomxil-bellagio.pc
- 
--docdir = $(DESTDIR)$(prefix)/share/doc/@PACKAGE@
- doc_DATA = README \
- 	   ChangeLog \
- 	   TODO
-diff -up libomxil-bellagio-0.9.3/src/omxregister.c.unused libomxil-bellagio-0.9.3/src/omxregister.c
---- libomxil-bellagio-0.9.3/src/omxregister.c.unused	2011-01-12 08:53:26.000000000 +0100
-+++ libomxil-bellagio-0.9.3/src/omxregister.c	2012-12-10 22:02:28.621695659 +0100
-@@ -248,7 +248,15 @@ static int buildComponentsList(FILE* omx
- 						}
- 						fptr(stComponents);
- 						err = fwrite(lib_absolute_path, 1, strlen(lib_absolute_path), omxregistryfp);
--						err = fwrite("\n", 1, 1, omxregistryfp);
-+						if (err != strlen(lib_absolute_path)) {
-+							DEBUG(DEB_LEV_ERR, "Failed to write %zu bytes to fd %d\n", strlen(lib_absolute_path), fileno(omxregistryfp));
-+							continue;
-+						}
-+						err = fwrite("\n", 1, strlen(buffer), omxregistryfp);
-+						if (err != strlen(buffer)) {
-+							DEBUG(DEB_LEV_ERR, "Failed to write %zu bytes to fd %d\n", strlen(buffer), fileno(omxregistryfp));
-+							continue;
-+						}
- 
- 
- 						for (i = 0; i<num_of_comp; i++) {
---- libomxil-bellagio-0.9.3/include/OMX_Types.h.orig 2011-01-12 08:53:26.000000000 +0100
-+++ libomxil-bellagio-0.9.3/include/OMX_Types.h 2013-02-25 09:53:55.000000000 +0100
-@@ -314,6 +314,18 @@
-  *  platform & operating specific object used to reference the window */
- typedef void* OMX_NATIVE_WINDOWTYPE;
-
-+
-+/** Define the OMX IL version that corresponds to this set of header files.
-+ *  We also define a combined version that can be used to write or compare
-+ *  values of the 32bit nVersion field, assuming a little endian architecture */
-+#define OMX_VERSION_MAJOR 1
-+#define OMX_VERSION_MINOR 1
-+#define OMX_VERSION_REVISION 2
-+#define OMX_VERSION_STEP 0
-+
-+#define OMX_VERSION ((OMX_VERSION_STEP<<24) | (OMX_VERSION_REVISION<<16) | (OMX_VERSION_MINOR<<8) | OMX_VERSION_MAJOR)
-+
-+
- /** The OMX_VERSIONTYPE union is used to specify the version for
-     a structure or component.  For a component, the version is entirely
-     specified by the component vendor.  Components doing the same function
diff --git a/pkgs/by-name/li/libomxil-bellagio/fno-common.patch b/pkgs/by-name/li/libomxil-bellagio/fno-common.patch
deleted file mode 100644
index be70391adaae..000000000000
--- a/pkgs/by-name/li/libomxil-bellagio/fno-common.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-Fix build faiure on gcc-10 (defaults to -fno-common).
---- a/src/omx_reference_resource_manager.c
-+++ b/src/omx_reference_resource_manager.c
-@@ -30,6 +30,11 @@
- #include "base/omx_base_component.h"
- #include "queue.h"
- 
-+int globalIndex;
-+NameIndexType *listOfcomponentRegistered;
-+ComponentListType **globalComponentList;
-+ComponentListType **globalWaitingComponentList;
-+
- /**
-  * This is the static base pointer of the list
-  */
---- a/src/omx_reference_resource_manager.h
-+++ b/src/omx_reference_resource_manager.h
-@@ -49,10 +49,10 @@ struct NameIndexType {
- };
- 
- 
--int globalIndex;
--NameIndexType *listOfcomponentRegistered;
--ComponentListType **globalComponentList;
--ComponentListType **globalWaitingComponentList;
-+extern int globalIndex;
-+extern NameIndexType *listOfcomponentRegistered;
-+extern ComponentListType **globalComponentList;
-+extern ComponentListType **globalWaitingComponentList;
- 
- OMX_ERRORTYPE RM_RegisterComponent(char *name, int max_components);
- OMX_ERRORTYPE addElemToList(ComponentListType **list, OMX_COMPONENTTYPE *openmaxStandComp, int index, OMX_BOOL bIsWaiting);
diff --git a/pkgs/by-name/li/libomxil-bellagio/package.nix b/pkgs/by-name/li/libomxil-bellagio/package.nix
deleted file mode 100644
index a7da8164be8d..000000000000
--- a/pkgs/by-name/li/libomxil-bellagio/package.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libomxil-bellagio";
-  version = "0.9.3";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/omxil/omxil/Bellagio%20${finalAttrs.version}/libomxil-bellagio-${finalAttrs.version}.tar.gz";
-    sha256 = "0k6p6h4npn8p1qlgq6z3jbfld6n1bqswzvxzndki937gr0lhfg2r";
-  };
-
-  configureFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "ac_cv_func_malloc_0_nonnull=yes"
-  ];
-
-  patches = [
-    ./fedora-fixes.patch
-    ./fno-common.patch
-    # Fix stack overread: https://sourceforge.net/p/omxil/patches/8/
-    (fetchurl {
-      name = "no-overread.patch";
-      url = "https://sourceforge.net/p/omxil/patches/8/attachment/0001-src-base-omx_base_component.c-fix-stack-overread.patch";
-      hash = "sha256-ElpiDxU0Ii4Ou8ebVx4Ne9UnB6mesC8cRj77N7LdovA=";
-    })
-  ];
-
-  # Disable parallel build as it fails as:
-  #    ld: cannot find -lomxil-bellagio
-  enableParallelBuilding = false;
-
-  doCheck = false; # fails
-
-  env.NIX_CFLAGS_COMPILE =
-    # stringop-truncation: see https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1028978
-    if stdenv.cc.isGNU then
-      "-Wno-error=array-bounds -Wno-error=stringop-overflow=8 -Wno-error=stringop-truncation"
-    else
-      let
-        isLLVM17 = stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17";
-      in
-      "-Wno-error=absolute-value -Wno-error=enum-conversion -Wno-error=logical-not-parentheses -Wno-error=non-literal-null-conversion${lib.optionalString isLLVM17 " -Wno-error=unused-but-set-variable"}";
-
-  meta = {
-    homepage = "https://omxil.sourceforge.net/";
-    description = "Opensource implementation of the Khronos OpenMAX Integration Layer API to access multimedia components";
-    mainProgram = "omxregister-bellagio";
-    license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c497984c83d0..4321c7f1067e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1485,6 +1485,7 @@ mapAliases {
   libmp3splt = throw "'libmp3splt' has been removed due to lack of maintenance upstream."; # Added 2025-05-17
   libmusicbrainz3 = throw "libmusicbrainz3 has been removed as it was obsolete and unused"; # Added 2025-09-16
   libmusicbrainz5 = libmusicbrainz; # Added 2025-09-16
+  libomxil-bellagio = throw "'libomxil-bellagio' has been removed, as it has been unmaintained upstream for over 15 years"; # Added 2026-11-07
   libosmo-sccp = throw "'libosmo-sccp' has been renamed to/replaced by 'libosmo-sigtran'"; # Converted to throw 2025-10-27
   libpng12 = "'libpng12' has been removed as it was suceptible to various security issues and long superseded by the libpng 1.6 ABI."; # Added 2026-10-23
   libpromhttp = throw "'libpromhttp' has been removed as it is broken and unmaintained upstream."; # Added 2025-06-16

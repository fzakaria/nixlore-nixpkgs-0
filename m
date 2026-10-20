From: "acmdf" <233685277+acmdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openni2: init at 2.2.0
Date: Tue, 20 Oct 2026 11:36:53 +0000
Message-ID: <576363.patch.890e294ae459@nixpkgs.nixlore.dev>
In-Reply-To: <576363@nixpkgs.nixlore.dev>
References: <576363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576363/commits/890e294ae459544fc6561a9a52bb58add7b337eb
X-GitHub-Login: acmdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openni2/libopenni2.pc         |  10 +
 pkgs/by-name/op/openni2/package.nix           |  95 +++++++++
 ...-path-of-config-files-to-etc-openni2.patch |  31 +++
 .../patches/Fix-GCC6-compilation.patch        | 190 ++++++++++++++++++
 .../Initialize-variable-for-gcc7.patch        |  21 ++
 .../fix-format-overflow-for-GCC7.patch        |  37 ++++
 6 files changed, 384 insertions(+)
 create mode 100644 pkgs/by-name/op/openni2/libopenni2.pc
 create mode 100644 pkgs/by-name/op/openni2/package.nix
 create mode 100644 pkgs/by-name/op/openni2/patches/Change-path-of-config-files-to-etc-openni2.patch
 create mode 100644 pkgs/by-name/op/openni2/patches/Fix-GCC6-compilation.patch
 create mode 100644 pkgs/by-name/op/openni2/patches/Initialize-variable-for-gcc7.patch
 create mode 100644 pkgs/by-name/op/openni2/patches/fix-format-overflow-for-GCC7.patch

diff --git a/pkgs/by-name/op/openni2/libopenni2.pc b/pkgs/by-name/op/openni2/libopenni2.pc
new file mode 100644
index 000000000000..40d8c9bda841
--- /dev/null
+++ b/pkgs/by-name/op/openni2/libopenni2.pc
@@ -0,0 +1,10 @@
+prefix=@PREFIX@
+exec_prefix=${prefix}
+libdir=${prefix}/lib
+includedir=${prefix}/include/openni2
+
+Name: openni2
+Description: A general purpose driver for all OpenNI cameras.
+Version: @VERSION@
+Cflags: -I${includedir}
+Libs: -L${libdir} -lOpenNI2
diff --git a/pkgs/by-name/op/openni2/package.nix b/pkgs/by-name/op/openni2/package.nix
new file mode 100644
index 000000000000..c6dfa9a62fb5
--- /dev/null
+++ b/pkgs/by-name/op/openni2/package.nix
@@ -0,0 +1,95 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  libusb1,
+  pkg-config,
+  freeglut,
+  libGLU,
+  libx11,
+  libjpeg_turbo,
+  openjdk,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openni2";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "structureio";
+    repo = "OpenNI2";
+    rev = "v${finalAttrs.version}-debian";
+    sha256 = "sha256-5ZisoZ5jvaGAmDnMvMOlgGYL+mI9pO7k+5aPgu/31lU=";
+  };
+
+  buildInputs = [
+    libusb1
+    freeglut
+    libGLU
+    libx11
+    libjpeg_turbo
+    openjdk
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  patches = [
+    ./patches/Change-path-of-config-files-to-etc-openni2.patch
+    ./patches/fix-format-overflow-for-GCC7.patch
+    ./patches/Fix-GCC6-compilation.patch
+    ./patches/Initialize-variable-for-gcc7.patch
+  ];
+
+  postInstall = ''
+    # directories creation
+    mkdir -p "$out/"{bin,include/openni2/{Driver,Linux-Arm,Linux-x86}}
+    mkdir -p "$out/lib/"{OpenNI2/Drivers,pkgconfig}
+    mkdir -p "$out/lib/udev/rules.d" # usb rules (udev rules)
+    mkdir -p "$out/etc/openni2/Drivers"  # config
+
+    # binaries and libraries
+    install    -m755 Bin/x64-Release/NiViewer             "$out/bin/NiViewer2"
+    install -D -m755 Bin/x64-Release/ClosestPointViewer   "$out/bin"
+    install -D -m755 Bin/x64-Release/EventBasedRead       "$out/bin"
+    install -D -m755 Bin/x64-Release/Multi*               "$out/bin"
+    install -D -m755 Bin/x64-Release/MWClosestPointApp    "$out/bin"
+    install -D -m755 Bin/x64-Release/PS*                  "$out/bin"
+    install -D -m755 Bin/x64-Release/Simple*              "$out/bin"
+    install -D -m755 Bin/x64-Release/*.so                 "$out/lib"
+    install -D -m755 Bin/x64-Release/OpenNI2/Drivers/*.so "$out/lib/OpenNI2/Drivers"
+
+    # includes
+    install -D -m644 Include/*.h         "$out/include/openni2"
+    install -D -m644 Include/Driver/*    "$out/include/openni2/Driver"
+    install -D -m644 Include/Linux-Arm/* "$out/include/openni2/Linux-Arm"
+    install -D -m644 Include/Linux-x86/* "$out/include/openni2/Linux-x86"
+
+    # udev rules
+    install -m644 Packaging/Linux/primesense-usb.rules "$out/lib/udev/rules.d/60-openni2-usb.rules"
+
+    # config
+    install -D -m644 Config/*.ini             "$out/etc/openni2"
+    install -D -m644 Config/OpenNI2/Drivers/* "$out/etc/openni2/Drivers"
+
+    cp ${./libopenni2.pc} $out/lib/pkgconfig/libopenni2.pc
+
+    substituteInPlace $out/lib/pkgconfig/libopenni2.pc \
+      --replace "@PREFIX@" "$out" \
+      --replace "@VERSION@" "$version"
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Drivers and libraries for the PrimeSense compatible depth sensors";
+    homepage = "http://structure.io/openni";
+    license = with lib.licenses; [
+      asl20
+    ];
+    maintainers = [ ];
+    platforms = with lib.platforms; linux ++ darwin;
+  };
+})
diff --git a/pkgs/by-name/op/openni2/patches/Change-path-of-config-files-to-etc-openni2.patch b/pkgs/by-name/op/openni2/patches/Change-path-of-config-files-to-etc-openni2.patch
new file mode 100644
index 000000000000..e624f75ad030
--- /dev/null
+++ b/pkgs/by-name/op/openni2/patches/Change-path-of-config-files-to-etc-openni2.patch
@@ -0,0 +1,31 @@
+From: Hauke Wintjen <hwintjen@rimpl-consulting.de>
+Date: Fri, 29 Mar 2013 21:16:28 +0100
+Subject: Change path of config files to /etc/openni2
+
+---
+ Source/Drivers/PS1080/Sensor/XnSensor.cpp |    2 +-
+ Source/Tools/NiViewer/NiViewer.cpp        |    2 +-
+ 2 files changed, 2 insertions(+), 2 deletions(-)
+
+--- a/Source/Tools/NiViewer/NiViewer.cpp
++++ b/Source/Tools/NiViewer/NiViewer.cpp
+@@ -96,7 +96,7 @@
+ // --------------------------------
+ // Defines
+ // --------------------------------
+-#define SAMPLE_XML_PATH "../../../../Data/SamplesConfig.xml"
++#define SAMPLE_XML_PATH "/etc/openni2/SamplesConfig.xml"
+ 
+ // --------------------------------
+ // Types
+--- a/Source/Core/OniContext.cpp
++++ b/Source/Core/OniContext.cpp
+@@ -23,7 +23,7 @@
+ #include <XnLog.h>
+ #include <XnOSCpp.h>
+ 
+-static const char* ONI_CONFIGURATION_FILE = "OpenNI.ini";
++static const char* ONI_CONFIGURATION_FILE = "/etc/openni2/OpenNI.ini";
+ static const char* ONI_DEFAULT_DRIVERS_REPOSITORY = "OpenNI2" XN_FILE_DIR_SEP "Drivers";
+ 
+ #define XN_MASK_ONI_CONTEXT "OniContext"
diff --git a/pkgs/by-name/op/openni2/patches/Fix-GCC6-compilation.patch b/pkgs/by-name/op/openni2/patches/Fix-GCC6-compilation.patch
new file mode 100644
index 000000000000..8227c97fd89b
--- /dev/null
+++ b/pkgs/by-name/op/openni2/patches/Fix-GCC6-compilation.patch
@@ -0,0 +1,190 @@
+From: Jochen Sprickerhof <git@jochen.sprickerhof.de>
+Date: Sat, 23 Jan 2016 15:56:22 +0100
+Subject: Fix GCC6 compilation
+
+* Ignore Warray-bounds
+* Rename equivalent to fix compilation on gcc6
+* Fix -Werror=misleading-indentation
+---
+ Source/Drivers/PS1080/Formats/XnFormatsMirror.cpp |  3 ++
+ ThirdParty/GL/glh/glh_glut2.h                     |  2 +-
+ ThirdParty/GL/glh/glh_linear.h                    | 66 +++++++++++------------
+ 3 files changed, 37 insertions(+), 34 deletions(-)
+
+diff --git a/Source/Drivers/PS1080/Formats/XnFormatsMirror.cpp b/Source/Drivers/PS1080/Formats/XnFormatsMirror.cpp
+index 120534c..7759333 100644
+--- a/Source/Drivers/PS1080/Formats/XnFormatsMirror.cpp
++++ b/Source/Drivers/PS1080/Formats/XnFormatsMirror.cpp
+@@ -26,6 +26,8 @@
+ #include "XnFormats.h"
+ #include <XnOS.h>
+ #include <XnLog.h>
++#pragma GCC diagnostic push
++#pragma GCC diagnostic ignored "-Warray-bounds"
+ 
+ //---------------------------------------------------------------------------
+ // Defines
+@@ -240,3 +242,4 @@ XnStatus XnFormatsMirrorPixelData(OniPixelFormat nOutputFormat, XnUChar* pBuffer
+ 		return XN_STATUS_ERROR;
+ 	}
+ }
++#pragma GCC diagnostic pop
+diff --git a/ThirdParty/GL/glh/glh_glut2.h b/ThirdParty/GL/glh/glh_glut2.h
+index 908a0fc..0430698 100644
+--- a/ThirdParty/GL/glh/glh_glut2.h
++++ b/ThirdParty/GL/glh/glh_glut2.h
+@@ -190,7 +190,7 @@ namespace glh
+   {
+       if (interactors.empty())
+ 	  return;
+-	  std::list<glut_interactor *>::iterator it = 
++      std::list<glut_interactor *>::iterator it = 
+ 		  std::find(interactors.begin(), interactors.end(), gi);
+ 	if(it != interactors.end())
+ 	  interactors.erase(it);
+diff --git a/ThirdParty/GL/glh/glh_linear.h b/ThirdParty/GL/glh/glh_linear.h
+index 422c05f..2e033ba 100644
+--- a/ThirdParty/GL/glh/glh_linear.h
++++ b/ThirdParty/GL/glh/glh_linear.h
+@@ -77,7 +77,7 @@ glh_linear.h
+ #define     GLH_EPSILON         GLH_REAL(10e-6)
+ #define     GLH_PI              GLH_REAL(3.1415926535897932384626433832795)    
+ 
+-#define     equivalent(a,b)     (((a < b + GLH_EPSILON) && (a > b - GLH_EPSILON)) ? true : false)
++#define     glh_equivalent(a,b)     (((a < b + GLH_EPSILON) && (a > b - GLH_EPSILON)) ? true : false)
+ 
+ namespace glh
+ {
+@@ -225,7 +225,7 @@ namespace glh
+ 		for(int i = 0; i < N; i++)
+ 			if(v1.v[i] != v2.v[i])
+ 				return false;
+-			return true;
++		return true;
+ 	}
+ 	
+ 	template <int N, class T> inline
+@@ -633,7 +633,7 @@ namespace glh
+ 			scp[i] = real(fabs(s[i][0]));
+ 			for(j=1;j<4;j++)
+ 				if(real(fabs(s[i][j])) > scp[i]) scp[i] = real(fabs(s[i][j]));
+-				if(scp[i] == 0.0) return minv; // singular matrix!
++			if(scp[i] == 0.0) return minv; // singular matrix!
+ 		}
+ 		
+ 		int pivot_to;
+@@ -647,26 +647,26 @@ namespace glh
+ 			for(p=i+1;p<4;p++)
+ 				if(real(fabs(s[p][i]/scp[p])) > scp_max)
+ 				{ scp_max = real(fabs(s[p][i]/scp[p])); pivot_to = p; }
+-				// Pivot if necessary
+-				if(pivot_to != i)
+-				{
+-					tmprow = s[i];
+-					s[i] = s[pivot_to];
+-					s[pivot_to] = tmprow;
+-					real tmpscp;
+-					tmpscp = scp[i];
+-					scp[i] = scp[pivot_to];
+-					scp[pivot_to] = tmpscp;
+-				}
+-				
+-				real mji;
+-				// perform gaussian elimination
+-				for(j=i+1;j<4;j++)
+-				{
+-					mji = s[j][i]/s[i][i];
+-					s[j][i] = 0.0;
+-					for(jj=i+1;jj<8;jj++)
+-						s[j][jj] -= mji*s[i][jj];
++			// Pivot if necessary
++			if(pivot_to != i)
++			{
++				tmprow = s[i];
++				s[i] = s[pivot_to];
++				s[pivot_to] = tmprow;
++				real tmpscp;
++				tmpscp = scp[i];
++				scp[i] = scp[pivot_to];
++				scp[pivot_to] = tmpscp;
++			}
++
++			real mji;
++			// perform gaussian elimination
++			for(j=i+1;j<4;j++)
++			{
++				mji = s[j][i]/s[i][i];
++				s[j][i] = 0.0;
++				for(jj=i+1;jj<8;jj++)
++					s[j][jj] -= mji*s[i][jj];
+ 				}
+ 		}
+ 		if(s[3][3] == 0.0) return minv; // singular matrix!
+@@ -702,7 +702,7 @@ namespace glh
+ 			for(j=0;j<4;j++)
+ 				minv(i,j) = s[i][j+4] / s[i][i];
+ 			
+-			return minv;
++		return minv;
+ 	}
+     
+     
+@@ -1093,7 +1093,7 @@ namespace glh
+ 
+         real norm = q[0] * q[0] + q[1] * q[1] + q[2] * q[2] + q[3] * q[3];
+ 
+-        s = (equivalent(norm,GLH_ZERO)) ? GLH_ZERO : ( GLH_TWO / norm );
++        s = (glh_equivalent(norm,GLH_ZERO)) ? GLH_ZERO : ( GLH_TWO / norm );
+ 
+         xs = q[0] * s;
+         ys = q[1] * s;
+@@ -1194,7 +1194,7 @@ namespace glh
+             theta *= real(0.5);
+             real sin_theta = real(sin(theta));
+ 
+-            if (!equivalent(sqnorm,GLH_ONE)) 
++            if (!glh_equivalent(sqnorm,GLH_ONE)) 
+               sin_theta /= real(sqrt(sqnorm));
+             x = sin_theta * axis.v[0];
+             y = sin_theta * axis.v[1];
+@@ -1216,14 +1216,14 @@ namespace glh
+ 
+         alpha = p1.dot(p2);
+ 
+-        if(equivalent(alpha,GLH_ONE))
++        if(glh_equivalent(alpha,GLH_ONE))
+         { 
+             *this = identity(); 
+             return *this; 
+         }
+ 
+         // ensures that the anti-parallel case leads to a positive dot
+-        if(equivalent(alpha,-GLH_ONE))
++        if(glh_equivalent(alpha,-GLH_ONE))
+         {
+             vec3 v;
+ 
+@@ -1280,7 +1280,7 @@ namespace glh
+     void normalize()
+     {
+         real rnorm = GLH_ONE / real(sqrt(w * w + x * x + y * y + z * z));
+-        if (equivalent(rnorm, GLH_ZERO))
++        if (glh_equivalent(rnorm, GLH_ZERO))
+             return;
+         x *= rnorm;
+         y *= rnorm;
+@@ -1439,10 +1439,10 @@ namespace glh
+     inline
+     bool operator == ( const quaternion & q1, const quaternion & q2 )
+     {
+-        return (equivalent(q1.x, q2.x) &&
+-		        equivalent(q1.y, q2.y) &&
+-		        equivalent(q1.z, q2.z) &&
+-		        equivalent(q1.w, q2.w) );
++        return (glh_equivalent(q1.x, q2.x) &&
++		        glh_equivalent(q1.y, q2.y) &&
++		        glh_equivalent(q1.z, q2.z) &&
++		        glh_equivalent(q1.w, q2.w) );
+     }
+ 
+     inline
diff --git a/pkgs/by-name/op/openni2/patches/Initialize-variable-for-gcc7.patch b/pkgs/by-name/op/openni2/patches/Initialize-variable-for-gcc7.patch
new file mode 100644
index 000000000000..321f0e1580e0
--- /dev/null
+++ b/pkgs/by-name/op/openni2/patches/Initialize-variable-for-gcc7.patch
@@ -0,0 +1,21 @@
+From: Jochen Sprickerhof <git@jochen.sprickerhof.de>
+Date: Tue, 8 Aug 2017 22:53:14 +0200
+Subject: Initialize variable for gcc7
+
+---
+ Source/Tools/NiViewer/Device.cpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/Source/Tools/NiViewer/Device.cpp b/Source/Tools/NiViewer/Device.cpp
+index 28cbfee..7037320 100644
+--- a/Source/Tools/NiViewer/Device.cpp
++++ b/Source/Tools/NiViewer/Device.cpp
+@@ -364,7 +364,7 @@ void toggleMirror(int )
+ 
+ void toggleCloseRange(int )
+ {
+-	bool bCloseRange;
++	bool bCloseRange = false;
+ 	g_depthStream.getProperty(XN_STREAM_PROPERTY_CLOSE_RANGE, &bCloseRange);
+ 
+ 	bCloseRange = !bCloseRange;
diff --git a/pkgs/by-name/op/openni2/patches/fix-format-overflow-for-GCC7.patch b/pkgs/by-name/op/openni2/patches/fix-format-overflow-for-GCC7.patch
new file mode 100644
index 000000000000..98c3922a8940
--- /dev/null
+++ b/pkgs/by-name/op/openni2/patches/fix-format-overflow-for-GCC7.patch
@@ -0,0 +1,37 @@
+From: Jochen Sprickerhof <git@jochen.sprickerhof.de>
+Date: Tue, 7 Feb 2017 17:30:41 +0100
+Subject: fix format-overflow for GCC7
+
+---
+ Source/Drivers/PS1080/Sensor/XnFrameStreamProcessor.cpp | 4 ++--
+ Source/Drivers/PS1080/Sensor/XnSensorFirmwareParams.cpp | 2 +-
+ 2 files changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/Source/Drivers/PS1080/Sensor/XnFrameStreamProcessor.cpp b/Source/Drivers/PS1080/Sensor/XnFrameStreamProcessor.cpp
+index 9663e41..62cf1c7 100644
+--- a/Source/Drivers/PS1080/Sensor/XnFrameStreamProcessor.cpp
++++ b/Source/Drivers/PS1080/Sensor/XnFrameStreamProcessor.cpp
+@@ -40,8 +40,8 @@ XnFrameStreamProcessor::XnFrameStreamProcessor(XnFrameStream* pStream, XnSensorS
+ 	m_nLastSOFPacketID(0),
+ 	m_nFirstPacketTimestamp(0)
+ {
+-	sprintf(m_csInDumpMask, "%sIn", pStream->GetType());
+-	sprintf(m_csInternalDumpMask, "Internal%s", pStream->GetType());
++	snprintf(m_csInDumpMask, 100, "%.90sIn", pStream->GetType());
++	snprintf(m_csInternalDumpMask, 100, "Internal%.90s", pStream->GetType());
+ 	m_InDump = xnDumpFileOpen(m_csInDumpMask, "%s_0.raw", m_csInDumpMask);
+ 	m_InternalDump = xnDumpFileOpen(m_csInternalDumpMask, "%s_0.raw", m_csInternalDumpMask);
+ }
+diff --git a/Source/Drivers/PS1080/Sensor/XnSensorFirmwareParams.cpp b/Source/Drivers/PS1080/Sensor/XnSensorFirmwareParams.cpp
+index f93f333..d962ec0 100644
+--- a/Source/Drivers/PS1080/Sensor/XnSensorFirmwareParams.cpp
++++ b/Source/Drivers/PS1080/Sensor/XnSensorFirmwareParams.cpp
+@@ -263,7 +263,7 @@ XnStatus XnSensorFirmwareParams::AddFirmwareParam(XnActualIntProperty& Property,
+ 	XN_IS_STATUS_OK(nRetVal);
+ 
+ 	XnChar csNewName[XN_DEVICE_MAX_STRING_LENGTH];
+-	sprintf(csNewName, "%s (%d)", Property.GetName(), nFirmwareParam);
++	snprintf(csNewName, XN_DEVICE_MAX_STRING_LENGTH, "%.150s (%d)", Property.GetName(), nFirmwareParam);
+ 
+ 	Property.UpdateName("Firmware", csNewName);
+ 	Property.SetLogSeverity(XN_LOG_VERBOSE);

From: "Edgar Pireyn" <edgar@pireyn.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frp: Security fix for CVE-2026-110619
Date: Mon, 19 Oct 2026 16:03:39 +0000
Message-ID: <576034.patch.9c064c92e151@nixpkgs.nixlore.dev>
In-Reply-To: <576034@nixpkgs.nixlore.dev>
References: <576034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576034/commits/9c064c92e1517c6d9de82739ba91c4968737908c
X-GitHub-Login: epireyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit patches the vulnerability described in #574384.

The patch was custom-made as upstream has not taken any action as far
as my knowledge goes.
---
 .../fr/frp/apply-middleware-pprof-path.patch  | 62 +++++++++++++++++++
 pkgs/by-name/fr/frp/package.nix               |  5 ++
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/fr/frp/apply-middleware-pprof-path.patch

diff --git a/pkgs/by-name/fr/frp/apply-middleware-pprof-path.patch b/pkgs/by-name/fr/frp/apply-middleware-pprof-path.patch
new file mode 100644
index 000000000000..348cfae56144
--- /dev/null
+++ b/pkgs/by-name/fr/frp/apply-middleware-pprof-path.patch
@@ -0,0 +1,62 @@
+diff --git a/client/api_router.go b/client/api_router.go
+index 82b73046..51e711ff 100644
+--- a/client/api_router.go
++++ b/client/api_router.go
+@@ -33,6 +33,11 @@ func (svr *Service) registerRouteHandlers(helper *httppkg.RouterRegisterHelper)
+ 	subRouter := helper.Router.NewRoute().Subrouter()
+ 	subRouter.Use(helper.AuthMiddleware)
+ 	subRouter.Use(httppkg.NewRequestLogger)
++
++	if svr.common.WebServer.PprofEnable {
++	   svr.webServer.RegisterPprofHandlers(subRouter)
++	}
++
+ 	subRouter.HandleFunc("/api/reload", httppkg.MakeHTTPHandlerFunc(apiController.Reload)).Methods(http.MethodGet)
+ 	subRouter.HandleFunc("/api/stop", httppkg.MakeHTTPHandlerFunc(apiController.Stop)).Methods(http.MethodPost)
+ 	subRouter.HandleFunc("/api/status", httppkg.MakeHTTPHandlerFunc(apiController.Status)).Methods(http.MethodGet)
+diff --git a/pkg/util/http/server.go b/pkg/util/http/server.go
+index 0bca8993..5f9c83ba 100644
+--- a/pkg/util/http/server.go
++++ b/pkg/util/http/server.go
+@@ -71,9 +71,6 @@ func NewServer(cfg v1.WebServerConfig) (*Server, error) {
+ 		hs:     hs,
+ 		router: router,
+ 	}
+-	if cfg.PprofEnable {
+-		s.registerPprofHandlers()
+-	}
+ 	if cfg.TLS != nil {
+ 		cert, err := tls.LoadX509KeyPair(cfg.TLS.CertFile, cfg.TLS.KeyFile)
+ 		if err != nil {
+@@ -121,10 +118,10 @@ func (s *Server) RouteRegister(register func(helper *RouterRegisterHelper)) {
+ 	})
+ }
+ 
+-func (s *Server) registerPprofHandlers() {
+-	s.router.HandleFunc("/debug/pprof/cmdline", pprof.Cmdline)
+-	s.router.HandleFunc("/debug/pprof/profile", pprof.Profile)
+-	s.router.HandleFunc("/debug/pprof/symbol", pprof.Symbol)
+-	s.router.HandleFunc("/debug/pprof/trace", pprof.Trace)
+-	s.router.PathPrefix("/debug/pprof/").HandlerFunc(pprof.Index)
++func (s *Server) RegisterPprofHandlers(router *mux.Router) {
++	router.HandleFunc("/debug/pprof/cmdline", pprof.Cmdline)
++	router.HandleFunc("/debug/pprof/profile", pprof.Profile)
++	router.HandleFunc("/debug/pprof/symbol", pprof.Symbol)
++	router.HandleFunc("/debug/pprof/trace", pprof.Trace)
++	router.PathPrefix("/debug/pprof/").HandlerFunc(pprof.Index)
+ }
+diff --git a/server/api_router.go b/server/api_router.go
+index 59a55016..3ec5bb17 100644
+--- a/server/api_router.go
++++ b/server/api_router.go
+@@ -36,6 +36,10 @@ func (svr *Service) registerRouteHandlers(helper *httppkg.RouterRegisterHelper)
+ 		subRouter.Handle("/metrics", promhttp.Handler())
+ 	}
+ 
++	if svr.cfg.WebServer.PprofEnable {
++		svr.webServer.RegisterPprofHandlers(subRouter)
++	}
++
+ 	apiController := adminapi.NewController(svr.cfg, svr.clientRegistry, svr.pxyManager)
+ 
+ 	// apis
diff --git a/pkgs/by-name/fr/frp/package.nix b/pkgs/by-name/fr/frp/package.nix
index 9eb81e1932f4..14c50c2c9a7c 100644
--- a/pkgs/by-name/fr/frp/package.nix
+++ b/pkgs/by-name/fr/frp/package.nix
@@ -22,6 +22,11 @@ buildGoModule (finalAttrs: {
 
   doCheck = false;
 
+  patches = [
+    # stopgap solution for CVE-2026-110619
+    ./apply-middleware-pprof-path.patch
+  ];
+
   subPackages = [
     "cmd/frpc"
     "cmd/frps"
